import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hikaru/features/library/domain/library_collection.dart';
import 'package:hikaru/features/library/domain/library_topic_content.dart';

/// Content that has a translation: the topics drawn as infographics in
/// every language (the ritual pages).
final List<String> _translatedTopics = [
  for (final page in libraryRitualPages) page.id,
];

/// Everything in a section except the translatable text: its type, the image
/// and icon names, the layout and the number of entries. A translation must
/// keep this identical to the English content.
List<String> _shape(LibraryTopicContent content) {
  final out = <String>[
    'hero:${content.hero?.asset}',
    'eyebrow:${content.eyebrow != null}',
    'subtitle:${content.subtitle != null}',
    'tagline:${content.tagline != null}',
  ];
  for (final section in content.sections) {
    out.add(switch (section) {
      LibraryHeading(:final sub) => 'heading:${sub != null}',
      LibraryParagraph(:final italic) => 'paragraph:$italic',
      LibraryImage(:final asset, :final small) => 'image:$asset:$small',
      LibraryCard(
        :final asset,
        :final icon,
        :final text,
        :final bullets,
        :final checks,
      ) =>
        'card:$asset:$icon:${text != null}:${bullets.length}:${checks.length}',
      LibraryCards(:final layout, :final items) =>
        'cards:$layout:${_items(items)}',
      LibraryRows(:final items) => 'rows:${_items(items)}',
      LibraryNumbered(:final items, :final circular) =>
        'numbered:$circular:${_items(items)}',
      LibraryChecklist(:final items) => 'checklist:${items.length}',
      LibraryBullets(:final items) => 'bullets:${items.length}',
      LibraryCta() => 'cta',
    });
  }
  return out;
}

String _items(List<LibraryItem> items) => [
  for (final item in items)
    '${item.icon}/${item.asset}/${item.desc.isNotEmpty}/${item.bullets.length}',
].join(',');

LibraryTopicContent _parse(String id, String asset) =>
    LibraryTopicContent.fromJson(
      id,
      libraryTopicSources[id]!,
      File(asset).readAsStringSync(),
    );

void main() {
  test('every translated language ships content for the ritual pages', () {
    for (final language in libraryContentTranslations) {
      for (final id in _translatedTopics) {
        final asset = libraryTopicSources[id]!.contentAssetFor(language);
        expect(File(asset).existsSync(), isTrue, reason: asset);
      }
    }
  });

  test('a language without a translation falls back to the English file', () {
    final source = libraryTopicSources['fascia']!;
    expect(source.contentAssetFor('en'), source.contentAsset);
    expect(source.contentAssetFor('fr'), source.contentAsset);
  });

  for (final language in libraryContentTranslations) {
    for (final id in _translatedTopics) {
      test('$id.$language keeps the structure of the English content', () {
        final source = libraryTopicSources[id]!;
        final english = _parse(id, source.contentAsset);
        final translated = _parse(id, source.contentAssetFor(language));

        expect(_shape(translated), _shape(english));
        expect(translated.title, isNot(english.title));
        // No string is left in English. Brand names and point codes
        // (ST2, GB14) are the only Latin text allowed.
        final brand = RegExp(r'HIKARU|LIFT|SCULPT', caseSensitive: false);
        final leftover = translated.allText.where(
          (text) => RegExp('[A-Za-z]{4,}').hasMatch(text.replaceAll(brand, '')),
        );
        expect(leftover, isEmpty);
      });
    }
  }
}

