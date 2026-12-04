import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/design_system/widgets/hikaru_back_button.dart';
import '../../../core/design_system/tokens/app_colors.dart';
import '../../../core/design_system/tokens/app_font_sizes.dart';
import '../../../core/design_system/tokens/app_spacing.dart';
import '../../../core/design_system/tokens/app_typography.dart';
import '../../../core/router/app_routes.dart';
import '../../splash/presentation/splash_controller.dart';
import '../../../l10n/app_localizations.dart';
import '../application/new_member_profile.dart';
import '../data/auth_gateway.dart';
import 'auth_background.dart';
import 'auth_field.dart';
import 'auth_page.dart';
import 'biometric_offer.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _birthdayController = TextEditingController();

  bool _busy = false;
  String? _usernameError;
  String? _nameError;
  String? _emailError;
  String? _passwordError;
  String? _birthdayError;
  String? _formError;

  /// The chosen birthday. The text field only displays it, so changing the
  /// language mid-form (the order of day and month differs) cannot alter it.
  DateTime? _birthdate;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _showBirthdate();
  }

  void _showBirthdate() {
    final date = _birthdate;
    if (date == null) return;
    final pattern = AppLocalizations.of(context).registerBirthdayFormat;
    _birthdayController.text = DateFormat(pattern).format(date);
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _birthdayController.dispose();
    super.dispose();
  }

  void _handleNameChanged(String value) {
    if (_nameError == null) return;
    setState(() => _nameError = null);
  }

  void _handleEmailChanged(String value) {
    if (_emailError == null) return;
    setState(() => _emailError = null);
  }

  void _handlePasswordChanged(String value) {
    if (_passwordError == null) return;
    setState(() => _passwordError = null);
  }

  Future<void> _handleBirthday() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year - 25),
      firstDate: DateTime(1900),
      lastDate: now,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.champagneGold,
              onPrimary: AppColors.darkIndigoBlue,
              surface: AppColors.darkIndigoBlue,
              onSurface: AppColors.white,
            ),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
    if (picked == null || !mounted) return;

    setState(() {
      _birthdate = picked;
      _showBirthdate();
      _birthdayError = null;
    });
  }

  void _handleBack() {
    if (context.canPop()) {
      context.pop();
      return;
    }
    context.go(AppRoutes.login);
  }

  Future<void> _handleContinue() async {
    if (_busy) return;
    final l10n = AppLocalizations.of(context);
    final username = _usernameController.text.trim();
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final emailLooksValid = identityLooksValid(email) && email.contains('@');
    final usernameValid = usernameIsAllowed(username);
    final passwordValid = passwordMeetsPolicy(password);
    // Cognito expects the ISO date, whatever the display language.
    final chosen = _birthdate;
    final birthdate = chosen == null
        ? null
        : DateFormat('yyyy-MM-dd').format(chosen);

    setState(() {
      _formError = null;
      _usernameError = username.isEmpty
          ? l10n.registerErrorUsernameRequired
          : usernameValid
          ? null
          : l10n.registerErrorUsernameInvalid;
      _nameError = name.isEmpty ? l10n.registerErrorNameRequired : null;
      _emailError = email.isEmpty
          ? l10n.authErrorEmailRequired
          : emailLooksValid
          ? null
          : l10n.authErrorEmailInvalid;
      _passwordError = password.isEmpty
          ? l10n.authErrorPasswordRequired
          : passwordValid
          ? null
          : l10n.authErrorPasswordPolicy;
      _birthdayError = birthdate == null
          ? l10n.registerErrorBirthdayRequired
          : null;
    });

    if (!usernameValid ||
        name.isEmpty ||
        !emailLooksValid ||
        !passwordValid ||
        birthdate == null) {
      return;
    }

    setState(() => _busy = true);
    try {
      final outcome = await ref
          .read(authGatewayProvider)
          .signUp(
            username: username,
            password: password,
            email: email,
            name: name,
            birthdate: birthdate,
          );
      if (!mounted) return;
      if (outcome == AuthSignUpOutcome.signedIn) {
        await useUsernameAsDisplayName(ref, username);
        if (!mounted) return;
        await offerBiometric(username, password);
        if (!mounted) return;
        final route = await routeForOpenSession(ref);
        if (!mounted) return;
        context.go(route);
        return;
      }
      // Resume after leaving the code screen: allow Resend immediately.
      final codeJustSent = outcome != AuthSignUpOutcome.confirmationResume;
      context.push(
        AppRoutes.confirmSignUp,
        extra: PendingConfirmation(
          username: username,
          password: password,
          codeJustSent: codeJustSent,
        ),
      );
    } on AuthRequestException catch (error) {
      if (!mounted) return;
      if (error.message == AuthRequestException.accountExists) {
        context.go(AppRoutes.loginAccountExists);
        return;
      }
      setState(() => _formError = error.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AuthPage(
      overlay: AuthBackground.registerOverlay,
      content: [
        const SizedBox(height: AppSpacing.s24),
        Align(
          alignment: Alignment.centerLeft,
          child: HikaruBackButton(onPressed: _busy ? null : _handleBack),
        ),
        const SizedBox(height: AppSpacing.s40),
        Text(
          l10n.registerTitle,
          textAlign: TextAlign.center,
          style: AppTypography.title.copyWith(
            color: AppColors.white,
            fontSize: AppFontSizes.s34,
            height: 1.15,
            shadows: authTextShadow,
          ),
        ),
        const SizedBox(height: AppSpacing.s8),
        Text(
          l10n.registerSubtitle,
          textAlign: TextAlign.center,
          style: AppTypography.body.copyWith(
            color: AppColors.fog,
            fontSize: AppFontSizes.s12,
            height: 1.5,
            letterSpacing: 0.3,
            shadows: authTextShadow,
          ),
        ),
        const SizedBox(height: AppSpacing.s18),
        AuthField(
          surfaceAlpha: 0.62,
          controller: _usernameController,
          label: l10n.registerUsernameLabel,
          hint: l10n.registerUsernameHint,
          icon: 'U',
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.newUsername],
          errorText: _usernameError,
          onChanged: (_) {
            if (_usernameError == null) return;
            setState(() => _usernameError = null);
          },
        ),
        const SizedBox(height: AppSpacing.s10),
        AuthField(
          surfaceAlpha: 0.62,
          controller: _nameController,
          label: l10n.registerFullNameLabel,
          hint: l10n.registerFullNameHint,
          icon: 'A',
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.name],
          errorText: _nameError,
          onChanged: _handleNameChanged,
        ),
        const SizedBox(height: AppSpacing.s10),
        AuthField(
          surfaceAlpha: 0.62,
          controller: _emailController,
          label: l10n.authEmailLabel,
          hint: l10n.authEmailHintExample,
          icon: '@',
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.email],
          errorText: _emailError,
          onChanged: _handleEmailChanged,
        ),
        const SizedBox(height: AppSpacing.s10),
        AuthField(
          surfaceAlpha: 0.62,
          controller: _passwordController,
          label: l10n.authPasswordLabel,
          hint: '••••••••',
          icon: '•••',
          obscureText: true,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.newPassword],
          errorText: _passwordError,
          onChanged: _handlePasswordChanged,
        ),
        const SizedBox(height: AppSpacing.s10),
        AuthField(
          surfaceAlpha: 0.62,
          controller: _birthdayController,
          label: l10n.registerBirthdayLabel,
          hint: l10n.registerBirthdayHint,
          icon: '☆',
          readOnly: true,
          onTap: _handleBirthday,
          errorText: _birthdayError,
          onChanged: (_) {},
        ),
      ],
      footer: [
        if (_formError != null) ...[
          Text(
            _formError!,
            textAlign: TextAlign.center,
            style: AppTypography.body.copyWith(
              color: AppColors.fog,
              fontSize: AppFontSizes.s12,
              height: 1.4,
            ),
          ),
          const SizedBox(height: AppSpacing.s12),
        ],
        AuthPillButton(
          label: l10n.registerContinue,
          backgroundColor: AppColors.champagneGold,
          foregroundColor: AppColors.darkIndigoBlue,
          glow: true,
          busy: _busy,
          onPressed: _handleContinue,
        ),
        const SizedBox(height: AppSpacing.s8),
        AuthSwitchPrompt(
          prompt: l10n.registerHaveAccount,
          action: l10n.registerLogIn,
          onPressed: _busy ? null : _handleBack,
        ),
      ],
    );
  }
}
