import 'package:flutter_test/flutter_test.dart';
import 'package:hikaru/features/crystals/domain/crystal.dart';
import 'package:hikaru/features/library/domain/library_article.dart';
import 'package:hikaru/features/library/domain/library_collection.dart';
import 'package:hikaru/features/library/domain/library_topic_content.dart';
import 'package:hikaru/features/library/presentation/library_merkaba_guide.dart';
import 'package:hikaru/features/merkaba/domain/merkaba_mudra_steps.dart';

void main() {
  test('library topics reuse source copy and omit empty sections', () {
    const ids = [
      libraryMerkabaId,
      'jade',
      'whiteQuartz',
      'redJasper',
      'obsidian',
      libraryRitualsId,
    ];

    for (final id in ids) {
      final article = libraryArticleFor(id);
      expect(article, isNotNull, reason: id);
      expect(article!.blocks, isNotEmpty);
      for (final block in article.blocks) {
        expect(block.heading.trim(), isNotEmpty);
        expect(block.body.trim(), isNotEmpty);
      }
    }

    expect(libraryArticleFor('amethyst'), isNull);

    final merkaba = libraryArticleFor(libraryMerkabaId)!;
    expect(
      merkaba.blocks.map((block) => block.body).join('\n'),
      contains('Inhale 4 seconds. Hold 4 seconds. Exhale 6 seconds.'),
    );
    expect(
      merkaba.blocks.map((block) => block.body).join('\n'),
      contains('Gyan Mudra'),
    );

    final jade = libraryArticleFor(Crystal.jade.name)!;
    expect(
      jade.blocks.map((block) => block.body),
      contains(Crystal.jade.purpose),
    );
    expect(jade.blocks.last.body, 'Harmony, Self-Love, Renewal');
    expect(
      jade.blocks.map((block) => block.body).join('\n'),
      contains(
        '528 Hz. Heart coherence, love & balance. Jade Harmony Protocol.',
      ),
    );

    final quartz = libraryArticleFor(Crystal.whiteQuartz.name)!;
    expect(
      Crystal.whiteQuartz.frequency,
      'Cellular Coherence Frequency • 528 Hz',
    );
    expect(Crystal.whiteQuartz.protocol, 'Quartz Illumination Protocol');
    expect(
      quartz.blocks.map((block) => block.body).join('\n'),
      contains(Crystal.whiteQuartz.frequency),
    );
    expect(
      quartz.blocks.map((block) => block.body).join('\n'),
      contains(Crystal.whiteQuartz.protocol),
    );

    final jasper = libraryArticleFor(Crystal.redJasper.name)!;
    expect(
      Crystal.redJasper.frequency,
      'Vitality & Vascular Flow Frequency • 639 Hz',
    );
    expect(Crystal.redJasper.protocol, 'Jasper Vitality Protocol');
    expect(
      jasper.blocks.map((block) => block.body).join('\n'),
      contains(Crystal.redJasper.frequency),
    );
    expect(
      jasper.blocks.map((block) => block.body).join('\n'),
      contains(Crystal.redJasper.protocol),
    );
    expect(Crystal.jade.frequency, '528 Hz');
    expect(Crystal.obsidian.frequency, '528 Hz');
    expect(Crystal.jade.protocol, 'Jade Harmony Protocol');
    expect(Crystal.obsidian.protocol, 'Obsidian Transformation Protocol');

    final rituals = libraryArticleFor(libraryRitualsId)!;
    expect(rituals.blocks.single.body, contains('Light, Moderate, Firm'));
    expect(rituals.blocks.single.body, contains('54 facial muscles'));
    expect(
      rituals.blocks.single.body,
      contains('528 Hz, Maestro Jorge Alfano'),
    );
  });

  test('library mudra how-to steps are not invented', () {
    const names = {
      'en': ['GYAN', 'APANA', 'PRANA', 'DHYANA', 'ANJALI'],
      'es': ['GYAN', 'APANA', 'PRANA', 'DHYANA', 'ANJALI'],
      'ru': ['ГЬЯН', 'АПАНА', 'ПРАНА', 'ДХЬЯНА', 'АНДЖАЛИ'],
    };
    const meanings = {
      'en': ['Wisdom', 'Release', 'Vitality', 'Meditation', 'Connection'],
      'es': ['Sabiduría', 'Liberación', 'Vitalidad', 'Meditación', 'Conexión'],
      'ru': [
        'Мудрость',
        'Освобождение',
        'Жизненная сила',
        'Медитация',
        'Связь',
      ],
    };
    for (final code in names.keys) {
      final mudras = merkabaMudraGuideFor(code);
      expect(mudras.map((mudra) => mudra.name), names[code], reason: code);
      expect(
        mudras.map((mudra) => mudra.meaning),
        meanings[code],
        reason: code,
      );
      expect(mudras.map((mudra) => mudra.steps.single), switch (code) {
        'es' => [
          gyanHowToEs,
          apanaHowToEs,
          pranaHowToEs,
          dhyanaHowToEs,
          anjaliHowToEs,
        ],
        'ru' => [
          gyanHowToRu,
          apanaHowToRu,
          pranaHowToRu,
          dhyanaHowToRu,
          anjaliHowToRu,
        ],
        _ => [
          gyanHowToEn,
          apanaHowToEn,
          pranaHowToEn,
          dhyanaHowToEn,
          anjaliHowToEn,
        ],
      }, reason: code);
      expect(
        mudras.every((mudra) => mudra.asset.endsWith('.webp')),
        isTrue,
        reason: code,
      );
    }
  });

  test('mudra steps attach to a matching card and nowhere else', () {
    const source = LibraryTopicSource(content: 'merkaba', images: 'merkaba');
    final content = LibraryTopicContent(
      id: libraryMerkabaId,
      source: source,
      title: 'THE MERKABA',
      sections: const [
        LibraryCards(LibraryCardsLayout.hscroll, [
          LibraryItem(label: 'GYAN', desc: 'Wisdom', asset: 'mudra_gyan.webp'),
          LibraryItem(
            label: 'APANA',
            desc: 'Release',
            asset: 'mudra_apana.webp',
          ),
        ]),
      ],
    );

    expect(content.withAssetSteps(const {}), same(content));

    final updated = content.withAssetSteps(const {
      'mudra_gyan.webp': ['step one'],
    });
    final cards = updated.sections.single as LibraryCards;
    expect(cards.items.first.bullets, ['step one']);
    expect(cards.items.last.bullets, isEmpty);
    expect(cards.items.last.desc, 'Release');
  });

  test('next library collection skips an unknown id', () {
    expect(nextLibraryCollection('amethyst'), isNull);
    expect(
      nextLibraryCollection(libraryCollections.last.id)?.id,
      libraryCollections.first.id,
    );
    expect(nextLibraryCollection('jade')?.id, 'whiteQuartz');
  });
}
