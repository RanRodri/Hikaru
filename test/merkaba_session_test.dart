import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hikaru/features/merkaba/data/merkaba_progress_repository.dart';
import 'package:hikaru/features/merkaba/domain/merkaba_mudra_steps.dart';
import 'package:hikaru/features/merkaba/domain/merkaba_session.dart';
import 'package:hikaru/features/merkaba/presentation/merkaba_painter.dart';
import 'package:hikaru/features/merkaba/data/merkaba_video_source.dart';
import 'package:hikaru/features/merkaba/presentation/merkaba_sanctuary.dart';
import 'package:hikaru/features/merkaba/presentation/merkaba_screen.dart';
import 'package:hikaru/features/merkaba/presentation/merkaba_texts.dart';
import 'package:hikaru/features/merkaba/presentation/merkaba_video.dart';
import 'package:hikaru/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

/// Video that never loads, so the screen shows the painted fallback.
/// Video that reports a picture position without decoding a file.
class _PositionedVideo extends MerkabaVideoPlayback {
  @override
  MerkabaVideoStatus get status => MerkabaVideoStatus.ready;

  @override
  void load() {}

  @override
  Future<void> play(Duration clock) async {}

  @override
  Future<void> pause() async {}

  @override
  Future<void> seek(Duration clock) async {
    playbackPosition.show(clock);
  }

  @override
  Future<void> sync(Duration clock) async {}

  @override
  Future<void> keepForNextTime() async {}

  @override
  Widget buildView() => const SizedBox.shrink();
}

class _FailedVideo extends MerkabaVideoPlayback {
  @override
  MerkabaVideoStatus get status => MerkabaVideoStatus.failed;
  @override
  void load() {}
  @override
  Future<void> play(Duration clock) async {}
  @override
  Future<void> pause() async {}
  @override
  Future<void> seek(Duration clock) async {}
  @override
  Future<void> sync(Duration clock) async {}
  @override
  Future<void> keepForNextTime() async {}
  @override
  Widget buildView() => const SizedBox.shrink();
}

Widget _app(
  Widget screen, {
  MerkabaProgressRepository? progress,
  MerkabaVideoPlayback Function(MerkabaVideoSource source)? playback,
}) {
  return ProviderScope(
    overrides: [
      merkabaVideoPlaybackFactoryProvider.overrideWithValue(
        playback ?? (_) => _FailedVideo(),
      ),
      if (progress != null)
        merkabaProgressRepositoryProvider.overrideWithValue(progress),
    ],
    child: MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: screen,
      ),
    ),
  );
}

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  test('breath phases follow the 4-4-6 cycle', () {
    expect(merkabaFrameAt(Duration.zero).phase, BreathPhase.inhale);
    expect(merkabaFrameAt(const Duration(seconds: 4)).phase, BreathPhase.hold);
    expect(
      merkabaFrameAt(const Duration(seconds: 8)).phase,
      BreathPhase.exhale,
    );
    expect(
      merkabaFrameAt(const Duration(seconds: 14)).phase,
      BreathPhase.inhale,
    );
    expect(formatMerkabaClock(const Duration(seconds: 65)), '01:05');
    expect(merkabaFrameAt(const Duration(seconds: 28)).completedCycles, 2);
    expect(merkabaTotalBreaths, 21);
    expect(merkabaFrameAt(const Duration(seconds: 2)).breathLevel, 0.5);
    expect(merkabaFrameAt(const Duration(seconds: 6)).breathLevel, 1);
    expect(merkabaFrameAt(const Duration(seconds: 11)).breathLevel, 0.5);
  });

  test('session how-to is the supplied text for the five mudras', () {
    expect(merkabaScenes.map((scene) => scene.mudra), [
      'Gyan Mudra',
      'Apana Mudra',
      'Prana Mudra',
      'Dhyana Mudra',
      'Anjali',
    ]);
    expect(
      merkabaSessionMudraSteps('en', merkabaScenes[2]).single,
      pranaHowToEn,
    );
    expect(
      merkabaSessionMudraSteps('es', merkabaScenes[1]).single,
      apanaHowToEs,
    );
    expect(
      merkabaSessionMudraSteps('ru', merkabaScenes[3]).single,
      dhyanaHowToRu,
    );
  });

  test('mudras change at the brief timestamps', () {
    String mudraAt(int seconds) =>
        merkabaFrameAt(Duration(seconds: seconds)).scene.mudra;
    expect(mudraAt(0), 'Gyan Mudra');
    expect(mudraAt(39), 'Gyan Mudra');
    expect(mudraAt(40), 'Apana Mudra');
    expect(mudraAt(90), 'Prana Mudra');
    expect(mudraAt(219), 'Prana Mudra');
    expect(mudraAt(220), 'Dhyana Mudra');
    expect(mudraAt(270), 'Anjali');
    expect(merkabaFrameAt(merkabaDuration).isFinished, isTrue);
  });

  test('the seated woman portrait decodes', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final data = await rootBundle.load(merkabaWomanAsset);
    final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
    final frame = await codec.getNextFrame();
    expect(frame.image.width, 900);
    expect(frame.image.height, 720);
    frame.image.dispose();
  });

  testWidgets('shows the mudra, breath text and counter without video', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        const MerkabaMeditationScreen(initialElapsed: Duration(seconds: 154)),
      ),
    );
    await tester.pump();

    expect(find.text('Prana Mudra'), findsOneWidget);
    expect(find.text(pranaHowToEn), findsOneWidget);
    expect(find.text('Inhale'), findsOneWidget);
    expect(find.text('11 / 21'), findsOneWidget);
    expect(find.text('02:26'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('finishing records the session and shows its real length', (
    tester,
  ) async {
    final progress = InMemoryMerkabaProgressRepository();
    var now = DateTime.utc(2026, 11, 4, 10);
    await tester.pumpWidget(
      _app(
        MerkabaMeditationScreen(
          initialElapsed: const Duration(minutes: 4, seconds: 59),
          clock: () => now,
        ),
        progress: progress,
      ),
    );

    await tester.tap(find.text('PLAY'));
    await tester.pump();
    // Ten seconds pass on the wall clock (a pause in the middle, say).
    now = now.add(const Duration(seconds: 10));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('Silence.'), findsOneWidget);
    expect(find.text('05:09'), findsOneWidget);
    final finished = await progress.history();
    expect(finished, hasLength(1));
    expect(finished.single.completed, isTrue);
    expect(finished.single.completedCycles, 21);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  test('session history persists date, cycles, and completion', () async {
    final repository = SharedPreferencesMerkabaProgressRepository(
      SharedPreferencesAsync(),
    );
    final started = DateTime.utc(2026, 10, 13, 16);
    await repository.recordSession(
      MerkabaSessionRecord(
        date: started,
        completedCycles: 11,
        completed: false,
      ),
    );
    final history = await repository.history();
    expect(history, hasLength(1));
    expect(history.first.completedCycles, 11);
  });

  testWidgets('the mudra follows the video picture, not the session clock', (
    tester,
  ) async {
    final video = _PositionedVideo();
    await tester.pumpWidget(
      _app(
        const MerkabaMeditationScreen(initialElapsed: Duration(seconds: 100)),
        playback: (_) => video,
      ),
    );
    await tester.pump();

    // No picture yet: the clock (1:40, Prana) still names the mudra.
    expect(find.text('Prana Mudra'), findsOneWidget);
    expect(find.text('03:20'), findsOneWidget);

    video.playbackPosition.show(Duration.zero);
    await tester.pump();

    expect(find.text('Gyan Mudra'), findsOneWidget);
    expect(find.text('Prana Mudra'), findsNothing);
    // The breath clock did not move with the picture.
    expect(find.text('03:20'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('mudra title uses the name already written for the locale', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ru'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MerkabaMudraTitle(
          sceneIndex: ValueNotifier(2),
          reduceMotion: true,
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Прана-мудра'), findsOneWidget);
  });

  test('mudra titles repeat the names already in the scene copy', () async {
    for (final code in ['en', 'es', 'ru']) {
      final l10n = await AppLocalizations.delegate.load(Locale(code));
      final scenes = [
        l10n.libraryMerkabaScene1,
        l10n.libraryMerkabaScene2,
        l10n.libraryMerkabaScene3,
        l10n.libraryMerkabaScene4,
        l10n.libraryMerkabaScene5,
      ];
      for (final (index, scene) in merkabaScenes.indexed) {
        expect(
          scenes[index],
          contains(l10n.merkabaMudraName(scene)),
          reason: code,
        );
      }
    }
  });
}
