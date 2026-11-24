import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hikaru/core/router/app_routes.dart';
import 'package:hikaru/features/auth/data/auth_gateway.dart';
import 'package:hikaru/features/auth/data/biometric_login.dart';
import 'package:hikaru/features/auth/data/device_biometric_login.dart';
import 'package:hikaru/features/auth/presentation/login_screen.dart';
import 'package:hikaru/features/auth/presentation/register_screen.dart';
import 'package:hikaru/features/auth/presentation/reset_password_screen.dart';
import 'package:hikaru/l10n/app_localizations.dart';
import 'package:intl/intl.dart';

void main() {
  test('detects Cognito messages that block password reset', () {
    expect(
      isUnconfirmedPasswordResetMessage(
        'Cannot reset password for the user as there is no registered/verified email or phone_number',
      ),
      isTrue,
    );
    expect(
      isUnconfirmedPasswordResetMessage(
        'User password cannot be reset in the current state.',
      ),
      isTrue,
    );
    expect(
      isUnconfirmedPasswordResetMessage('Incorrect username or password.'),
      isFalse,
    );
  });

  testWidgets('register resumes confirmation when the user already exists', (
    tester,
  ) async {
    await _pumpPhone(tester);
    final auth = _FlowAuthGateway()
      ..signUpOutcome = AuthSignUpOutcome.confirmationResume;
    final router = GoRouter(
      initialLocation: AppRoutes.register,
      routes: [
        GoRoute(
          path: AppRoutes.register,
          builder: (context, state) => const RegisterScreen(),
        ),
        GoRoute(
          path: AppRoutes.confirmSignUp,
          builder: (context, state) {
            final pending = state.extra;
            if (pending is! PendingConfirmation) {
              return const Text('MISSING PENDING');
            }
            return Text(
              'CONFIRM ${pending.username} codeJustSent=${pending.codeJustSent}',
            );
          },
        ),
        GoRoute(
          path: AppRoutes.login,
          builder: (context, state) => const Text('LOGIN'),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(_app(auth: auth, router: router));
    await tester.pumpAndSettle();
    await _fillRegisterForm(tester);
    await tester.ensureVisible(find.text('BEGIN YOUR JOURNEY'));
    await tester.tap(find.text('BEGIN YOUR JOURNEY'));
    await tester.pumpAndSettle();

    expect(find.text('CONFIRM ada codeJustSent=false'), findsOneWidget);
  });

  testWidgets('register sends existing accounts to login', (tester) async {
    await _pumpPhone(tester);
    final auth = _FlowAuthGateway()
      ..signUpError = const AuthRequestException(
        AuthRequestException.accountExists,
      );
    final router = GoRouter(
      initialLocation: AppRoutes.register,
      routes: [
        GoRoute(
          path: AppRoutes.register,
          builder: (context, state) => const RegisterScreen(),
        ),
        GoRoute(
          path: AppRoutes.login,
          builder: (context, state) {
            final query = state.uri.queryParameters;
            return LoginScreen(
              accountExists: AppRoutes.isAccountExists(query),
            );
          },
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(_app(auth: auth, router: router));
    await tester.pumpAndSettle();
    await _fillRegisterForm(tester);
    await tester.ensureVisible(find.text('BEGIN YOUR JOURNEY'));
    await tester.tap(find.text('BEGIN YOUR JOURNEY'));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('This account already exists'),
      findsOneWidget,
    );
  });

  testWidgets('login opens confirmation when Cognito requires it', (
    tester,
  ) async {
    await _pumpPhone(tester);
    final auth = _FlowAuthGateway()
      ..signInError = const AuthRequestException('confirmation-required');
    final router = GoRouter(
      initialLocation: AppRoutes.login,
      routes: [
        GoRoute(
          path: AppRoutes.login,
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: AppRoutes.confirmSignUp,
          builder: (context, state) {
            final pending = state.extra;
            if (pending is! PendingConfirmation) {
              return const Text('MISSING PENDING');
            }
            return Text('CONFIRM ${pending.username}');
          },
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(_app(auth: auth, router: router));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), 'ada');
    await tester.enterText(find.byType(TextField).at(1), 'Secret1!');
    await tester.tap(find.text('SIGN IN'));
    await tester.pumpAndSettle();

    expect(find.text('CONFIRM ada'), findsOneWidget);
  });

  testWidgets('reset explains when the account is still unconfirmed', (
    tester,
  ) async {
    await _pumpPhone(tester);
    final auth = _FlowAuthGateway()
      ..resetError = const AuthRequestException(
        AuthRequestException.unconfirmedAccount,
      );
    final router = GoRouter(
      initialLocation: AppRoutes.resetPassword,
      routes: [
        GoRoute(
          path: AppRoutes.resetPassword,
          builder: (context, state) => const ResetPasswordScreen(),
        ),
        GoRoute(
          path: AppRoutes.login,
          builder: (context, state) => const Text('LOGIN'),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(_app(auth: auth, router: router));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'ada');
    await tester.tap(find.text('SEND CODE'));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Confirm your email before resetting'),
      findsOneWidget,
    );
  });
}

Future<void> _pumpPhone(WidgetTester tester) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Widget _app({required AuthGateway auth, required GoRouter router}) {
  return ProviderScope(
    overrides: [
      authGatewayProvider.overrideWithValue(auth),
      biometricGateProvider.overrideWithValue(_NoBiometrics()),
      biometricSecretStoreProvider.overrideWithValue(
        MemoryBiometricSecretStore(),
      ),
    ],
    child: MaterialApp.router(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
    ),
  );
}

Future<void> _fillRegisterForm(WidgetTester tester) async {
  final fields = find.byType(TextField);
  await tester.enterText(fields.at(0), 'ada');
  await tester.enterText(fields.at(1), 'Ada Lovelace');
  await tester.enterText(fields.at(2), 'ada@example.com');
  await tester.enterText(fields.at(3), 'Secret1!');
  await tester.tap(fields.at(4));
  await tester.pumpAndSettle();
  // Date picker: confirm the default day so birthday validates.
  await tester.tap(find.text('OK'));
  await tester.pumpAndSettle();
  // Ensure the birthday field kept a parseable value for the locale pattern.
  final birthday = find.byType(TextField).at(4);
  final controller = tester.widget<TextField>(birthday).controller;
  if (controller != null && controller.text.trim().isEmpty) {
    controller.text = DateFormat('MM / dd / yyyy').format(DateTime(1990, 1, 1));
  }
}

class _NoBiometrics implements BiometricGate {
  @override
  Future<bool> authenticate({required String reason}) async => false;

  @override
  Future<BiometricKind> available() async => BiometricKind.none;
}

class _FlowAuthGateway implements AuthGateway {
  AuthSignUpOutcome signUpOutcome = AuthSignUpOutcome.signedIn;
  AuthRequestException? signUpError;
  AuthRequestException? signInError;
  AuthRequestException? resetError;

  @override
  Future<void> signOut() async {}

  @override
  Future<void> resendSignUpCode({required String username}) async {}

  @override
  Future<void> confirmSignUp({
    required String username,
    required String confirmationCode,
  }) async {}

  @override
  Future<bool> hasSession() async => false;

  @override
  Future<void> signIn({
    required String username,
    required String password,
  }) async {
    if (signInError != null) throw signInError!;
  }

  @override
  Future<AuthSignUpOutcome> signUp({
    required String username,
    required String password,
    required String email,
    required String name,
    String? birthdate,
  }) async {
    if (signUpError != null) throw signUpError!;
    return signUpOutcome;
  }

  @override
  Future<void> requestPasswordReset({required String username}) async {
    if (resetError != null) throw resetError!;
  }

  @override
  Future<void> confirmPasswordReset({
    required String username,
    required String newPassword,
    required String confirmationCode,
  }) async {}
}
