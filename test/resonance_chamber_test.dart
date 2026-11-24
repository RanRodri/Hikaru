import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hikaru/core/design_system/theme/app_theme.dart';
import 'package:hikaru/features/crystals/application/selected_crystal_controller.dart';
import 'package:hikaru/core/media/remote_image.dart';
import 'package:hikaru/features/crystals/domain/crystal.dart';
import 'package:hikaru/features/listening_room/application/journey_recommendation_controller.dart';
import 'package:hikaru/features/listening_room/domain/discovery_quiz.dart';
import 'package:hikaru/features/listening_room/domain/journey_recommendation.dart';
import 'package:hikaru/features/listening_room/domain/quiz_answers.dart';
import 'package:hikaru/features/resonance_chamber/presentation/resonance_chamber_screen.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:hikaru/l10n/app_localizations.dart';

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  testWidgets('reveals crystal and protocol without frequency audio', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final container = ProviderContainer();
    addTearDown(container.dispose);

    final recommendation = buildJourneyRecommendation(
      Crystal.obsidian,
      const QuizAnswers({
        1: {QuizOptionIds.q1DeeplyHydrate},
        7: {QuizOptionIds.q7Grounded},
        9: {QuizOptionIds.q9ClarityRenewal},
      }),
    );

    await container
        .read(selectedCrystalProvider.notifier)
        .select(Crystal.obsidian);
    await container
        .read(journeyRecommendationControllerProvider.notifier)
        .save(recommendation);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: AppTheme.dark,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ResonanceChamberScreen(),
        ),
      ),
    );
    await _pumpReveal(tester);

    expect(
      find.text('This Is Your Protocol\nFor The Next 30 Days'),
      findsOneWidget,
    );
    expect(find.text('Your Hikaru Journey Has Been Revealed'), findsOneWidget);
    expect(find.text('Your Daily Ritual'), findsOneWidget);
    expect(find.text('Merkaba'), findsOneWidget);
    expect(find.text('Facial ritual'), findsOneWidget);
    expect(find.text('Body ritual'), findsOneWidget);
    expect(find.text('Crystal & cymatics'), findsOneWidget);
    expect(find.bySemanticsLabel('Assigned crystal OBSIDIAN'), findsOneWidget);
    expect(find.text('The Mirror of the Unseen'), findsNothing);
    expect(find.text('ENTER MY HIKARU SANCTUARY'), findsOneWidget);
    expect(find.text('639 Hz'), findsNothing);
    expect(find.text('THE ALIGNMENT TRIAD'), findsNothing);
    expect(find.bySemanticsLabel('Your cymatic signature'), findsNothing);
    expect(_sceneImage('obsidian.png'), findsOneWidget);
  });

  testWidgets('falls back to selected crystal when recommendation is absent', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final container = ProviderContainer();
    addTearDown(container.dispose);

    await container.read(selectedCrystalProvider.notifier).select(Crystal.jade);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: AppTheme.dark,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ResonanceChamberScreen(),
        ),
      ),
    );
    await _pumpReveal(tester);

    expect(find.bySemanticsLabel('Assigned crystal JADE'), findsOneWidget);
    expect(find.text('The Garden of Harmony'), findsNothing);
    expect(_sceneImage('jade.png'), findsOneWidget);
  });

  testWidgets('keeps the sanctuary button above an open keyboard', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    tester.view.viewInsets = const FakeViewPadding(bottom: 336);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetViewInsets);

    final container = ProviderContainer();
    addTearDown(container.dispose);

    await container.read(selectedCrystalProvider.notifier).select(Crystal.jade);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: AppTheme.dark,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ResonanceChamberScreen(),
        ),
      ),
    );
    await _pumpReveal(tester);

    final button = find.text('ENTER MY HIKARU SANCTUARY');
    expect(button, findsOneWidget);
    final keyboardTop = 844 - 336;
    expect(tester.getRect(button).bottom, lessThan(keyboardTop));
  });
}

Finder _sceneImage(String fileName) => find.byWidgetPredicate(
  (widget) => widget is RemoteImage && widget.fileName == fileName,
);

/// The reveal never settles: its cymatics move on purpose. Advance time instead.
Future<void> _pumpReveal(WidgetTester tester) async {
  for (var frame = 0; frame < 20; frame++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}
