import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/design_system/tokens/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/library_article.dart';
import '../domain/library_collection.dart';
import '../domain/library_topic_content.dart';
import 'library_detail_screen.dart';
import 'library_merkaba_guide.dart';
import 'library_topic_screen.dart';

final Map<String, Future<LibraryTopicContent>> _topicCache = {};

/// Attaches the guide's how-to steps to the Merkaba infographic cards.
///
/// The steps live with the guide copy (one list per language). They are
/// empty until that text exists, so the English page stays as published.
LibraryTopicContent _withMudraSteps(
  LibraryTopicContent content,
  Locale locale,
) {
  if (content.id != libraryMerkabaId) return content;
  final steps = <String, List<String>>{
    for (final mudra in merkabaMudraGuideFor(locale.languageCode))
      if (mudra.steps.isNotEmpty) mudra.fileName: mudra.steps,
  };
  return content.withAssetSteps(steps);
}

/// Loads and parses the topic's content JSON, once per id and language.
///
/// Uses the translation for [languageCode] when the topic has one and falls
/// back to the English content if that file cannot be loaded.
Future<LibraryTopicContent> loadLibraryTopic(
  String id, {
  String languageCode = 'en',
  AssetBundle? bundle,
}) {
  final source = libraryTopicSources[id];
  if (source == null) {
    return Future.error(ArgumentError.value(id, 'id', 'No topic source'));
  }
  final assets = bundle ?? rootBundle;

  Future<LibraryTopicContent> load(String asset) => assets
      .loadString(asset)
      .then((json) => LibraryTopicContent.fromJson(id, source, json));

  return _topicCache.putIfAbsent('$id/$languageCode', () {
    final asset = source.contentAssetFor(languageCode);
    if (asset == source.contentAsset) return load(asset);
    return load(asset).catchError((Object _) => load(source.contentAsset));
  });
}

/// Chooses how a library id is drawn.
///
/// - The Hikaru Ritual and its four method topics (Gua Sha, Meridians,
///   Lymphatic, Fascia) open together as swipeable pages, starting at the
///   requested one.
/// - Jade uses a provisional infographic assembled from existing app copy.
/// - Topics with infographic copy use [LibraryTopicScreen]. Merkaba and the
///   crystals keep the translated chapter view in Spanish for now.
class LibraryTopicPage extends StatelessWidget {
  const LibraryTopicPage({super.key, required this.topicId});

  final String topicId;

  /// Languages whose Merkaba and crystal pages use the translated chapter
  /// view, because their infographic content only exists in English.
  static const Set<String> chapterViewLanguages = {'es', 'ru'};

  static bool usesInfographic(String id, Locale locale) {
    if (!libraryTopicSources.containsKey(id)) return false;
    if (libraryRitualPageIndex(id) >= 0) return true;
    return !chapterViewLanguages.contains(locale.languageCode);
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    if (!usesInfographic(topicId, locale)) {
      return LibraryDetailScreen(article: libraryArticleFor(topicId)!);
    }

    final ritualPage = libraryRitualPageIndex(topicId);
    if (ritualPage >= 0) return _RitualPages(initialPage: ritualPage);

    return FutureBuilder<LibraryTopicContent>(
      future: loadLibraryTopic(topicId, languageCode: locale.languageCode),
      builder: (context, snapshot) {
        final content = snapshot.data;
        if (content != null) {
          return LibraryTopicScreen(content: _withMudraSteps(content, locale));
        }
        if (snapshot.hasError) {
          final article = libraryArticleFor(topicId);
          if (article != null) return LibraryDetailScreen(article: article);
        }
        return const Scaffold(backgroundColor: AppColors.darkIndigoBlue);
      },
    );
  }
}

class _RitualPages extends StatefulWidget {
  const _RitualPages({required this.initialPage});

  final int initialPage;

  @override
  State<_RitualPages> createState() => _RitualPagesState();
}

class _RitualPagesState extends State<_RitualPages> {
  String? _languageCode;
  late Future<List<LibraryTopicContent>> _pages;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final code = Localizations.localeOf(context).languageCode;
    if (code == _languageCode) return;
    _languageCode = code;
    _pages = Future.wait([
      for (final page in libraryRitualPages)
        loadLibraryTopic(page.id, languageCode: code),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FutureBuilder<List<LibraryTopicContent>>(
      future: _pages,
      builder: (context, snapshot) {
        final pages = snapshot.data;
        if (pages == null) {
          return const Scaffold(backgroundColor: AppColors.darkIndigoBlue);
        }
        return LibraryTopicScreen.paged(
          pages: pages,
          initialPage: widget.initialPage,
          tabs: [
            for (final page in libraryRitualPages)
              LibraryTopicTab(
                label: l10n.libraryTextRitualTab(page.id),
                thumbnail: page.imageAsset,
              ),
          ],
        );
      },
    );
  }
}
