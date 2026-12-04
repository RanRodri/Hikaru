import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hikaru/core/design_system/widgets/hikaru_language_button.dart';
import 'package:hikaru/core/localization/locale_controller.dart';
import 'package:hikaru/core/localization/locale_repository.dart';
import 'package:hikaru/core/localization/supported_locales.dart';
import 'package:hikaru/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

/// Mirrors how `HikaruApp` follows the saved language.
class _App extends ConsumerWidget {
  const _App();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeControllerProvider).value ?? defaultLocale;
    return MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: supportedLocales,
      home: const Scaffold(body: Center(child: HikaruLanguageButton())),
    );
  }
}

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  testWidgets(
    'the globe lists every language by its own name and switches it',
    (tester) async {
      await tester.pumpWidget(const ProviderScope(child: _App()));
      await tester.pumpAndSettle();

      expect(find.byTooltip('Change language'), findsOneWidget);

      await tester.tap(find.byType(HikaruLanguageButton));
      await tester.pumpAndSettle();
      expect(find.text('English'), findsOneWidget);
      expect(find.text('Español'), findsOneWidget);
      expect(find.text('Русский'), findsOneWidget);

      await tester.tap(
        find.widgetWithText(CheckedPopupMenuItem<Locale>, 'Русский'),
      );
      await tester.pumpAndSettle();

      expect(find.byTooltip('Изменить язык'), findsOneWidget);
      final saved = await LocaleRepository(SharedPreferencesAsync()).read();
      expect(saved, const Locale('ru'));
    },
  );
}
