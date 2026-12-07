import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('ru'),
  ];

  /// Native name of this locale, shown in the language selector.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageName;

  /// No description provided for @sanctuaryWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to'**
  String get sanctuaryWelcome;

  /// No description provided for @sanctuaryTitle.
  ///
  /// In en, this message translates to:
  /// **'HIKARU SANCTUARY'**
  String get sanctuaryTitle;

  /// No description provided for @sanctuaryTagline.
  ///
  /// In en, this message translates to:
  /// **'Where Beauty Meets Frequency.'**
  String get sanctuaryTagline;

  /// No description provided for @sanctuaryEnter.
  ///
  /// In en, this message translates to:
  /// **'ENTER THE SANCTUARY'**
  String get sanctuaryEnter;

  /// No description provided for @discoveryRoomEyebrow.
  ///
  /// In en, this message translates to:
  /// **'THE DISCOVERY ROOM'**
  String get discoveryRoomEyebrow;

  /// No description provided for @discoveryHeadline.
  ///
  /// In en, this message translates to:
  /// **'Your Journey\nBegins With You'**
  String get discoveryHeadline;

  /// No description provided for @discoveryStepKnowYouTitle.
  ///
  /// In en, this message translates to:
  /// **'GETTING TO KNOW YOU'**
  String get discoveryStepKnowYouTitle;

  /// No description provided for @discoveryStepKnowYouBody.
  ///
  /// In en, this message translates to:
  /// **'A few details to make your Hikaru experience uniquely yours.'**
  String get discoveryStepKnowYouBody;

  /// No description provided for @discoveryStepSkinTitle.
  ///
  /// In en, this message translates to:
  /// **'YOUR SKIN JOURNEY'**
  String get discoveryStepSkinTitle;

  /// No description provided for @discoveryStepSkinBody.
  ///
  /// In en, this message translates to:
  /// **'Optional photos to help you observe your progress over time.'**
  String get discoveryStepSkinBody;

  /// No description provided for @discoveryStepPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'YOUR PRIVACY'**
  String get discoveryStepPrivacyTitle;

  /// No description provided for @discoveryStepPrivacyBody.
  ///
  /// In en, this message translates to:
  /// **'Your information is yours. Your trust is our priority.'**
  String get discoveryStepPrivacyBody;

  /// No description provided for @discoveryStepChoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'ALWAYS YOUR CHOICE'**
  String get discoveryStepChoiceTitle;

  /// No description provided for @discoveryStepChoiceBody.
  ///
  /// In en, this message translates to:
  /// **'You decide what to share and how to personalize your experience.'**
  String get discoveryStepChoiceBody;

  /// No description provided for @discoveryBegin.
  ///
  /// In en, this message translates to:
  /// **'BEGIN MY DISCOVERY'**
  String get discoveryBegin;

  /// No description provided for @discoveryFooter.
  ///
  /// In en, this message translates to:
  /// **'BEAUTY MEETS FREQUENCY'**
  String get discoveryFooter;

  /// No description provided for @ritualHeadline.
  ///
  /// In en, this message translates to:
  /// **'Your Sanctuary\nAwaits'**
  String get ritualHeadline;

  /// No description provided for @ritualSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Discover a new ritual; where beauty, intention and longevity come together.'**
  String get ritualSubtitle;

  /// No description provided for @ritualChoosePath.
  ///
  /// In en, this message translates to:
  /// **'CHOOSE YOUR PATH'**
  String get ritualChoosePath;

  /// No description provided for @ritualPathNoHikaruTitle.
  ///
  /// In en, this message translates to:
  /// **'I DON\'T HAVE\nMY HIKARU YET'**
  String get ritualPathNoHikaruTitle;

  /// No description provided for @ritualPathNoHikaruAction.
  ///
  /// In en, this message translates to:
  /// **'DISCOVER HIKARU'**
  String get ritualPathNoHikaruAction;

  /// No description provided for @ritualPathHaveHikaruTitle.
  ///
  /// In en, this message translates to:
  /// **'I ALREADY HAVE\nMY HIKARU'**
  String get ritualPathHaveHikaruTitle;

  /// No description provided for @ritualPathHaveHikaruAction.
  ///
  /// In en, this message translates to:
  /// **'BEGIN MY RITUAL'**
  String get ritualPathHaveHikaruAction;

  /// No description provided for @ritualFooter.
  ///
  /// In en, this message translates to:
  /// **'EVERY RITUAL BEGINS WITH INTENTION.\nYOU DESERVE THIS MOMENT.'**
  String get ritualFooter;

  /// Title shown in the in-app store browser header.
  ///
  /// In en, this message translates to:
  /// **'HIKARU STORE'**
  String get storeTitle;

  /// Accessibility label for the button that closes the in-app store.
  ///
  /// In en, this message translates to:
  /// **'Close store'**
  String get storeClose;

  /// Message shown when the store page fails to load.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t reach the store. Check your connection and try again.'**
  String get storeLoadError;

  /// Button to retry loading the store page.
  ///
  /// In en, this message translates to:
  /// **'TRY AGAIN'**
  String get storeRetry;

  /// No description provided for @authEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmailLabel;

  /// No description provided for @authEmailHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get authEmailHint;

  /// No description provided for @authEmailHintExample.
  ///
  /// In en, this message translates to:
  /// **'you@domain.com'**
  String get authEmailHintExample;

  /// No description provided for @authPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPasswordLabel;

  /// No description provided for @authPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get authPasswordHint;

  /// No description provided for @authErrorEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get authErrorEmailRequired;

  /// No description provided for @authErrorEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get authErrorEmailInvalid;

  /// No description provided for @authErrorPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get authErrorPasswordRequired;

  /// No description provided for @authErrorPasswordPolicy.
  ///
  /// In en, this message translates to:
  /// **'Use 8 characters with upper, lower, number, and a symbol'**
  String get authErrorPasswordPolicy;

  /// No description provided for @authIdentityLabel.
  ///
  /// In en, this message translates to:
  /// **'Email or username'**
  String get authIdentityLabel;

  /// No description provided for @authIdentityHint.
  ///
  /// In en, this message translates to:
  /// **'username or you@domain.com'**
  String get authIdentityHint;

  /// No description provided for @authErrorIdentityRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your email or username'**
  String get authErrorIdentityRequired;

  /// No description provided for @registerUsernameLabel.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get registerUsernameLabel;

  /// No description provided for @registerUsernameHint.
  ///
  /// In en, this message translates to:
  /// **'Not your email'**
  String get registerUsernameHint;

  /// No description provided for @registerErrorUsernameRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a username'**
  String get registerErrorUsernameRequired;

  /// No description provided for @registerErrorUsernameInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use letters and numbers, not an email'**
  String get registerErrorUsernameInvalid;

  /// No description provided for @confirmSignUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm your email'**
  String get confirmSignUpTitle;

  /// No description provided for @confirmSignUpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the code we sent you.'**
  String get confirmSignUpSubtitle;

  /// No description provided for @confirmSignUpCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get confirmSignUpCodeLabel;

  /// No description provided for @confirmSignUpCodeHint.
  ///
  /// In en, this message translates to:
  /// **'123456'**
  String get confirmSignUpCodeHint;

  /// No description provided for @confirmSignUpAction.
  ///
  /// In en, this message translates to:
  /// **'CONFIRM'**
  String get confirmSignUpAction;

  /// No description provided for @confirmSignUpErrorCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the code'**
  String get confirmSignUpErrorCode;

  /// No description provided for @confirmSignUpResend.
  ///
  /// In en, this message translates to:
  /// **'RESEND CODE'**
  String get confirmSignUpResend;

  /// Disabled resend button while the wait runs. time is m:ss.
  ///
  /// In en, this message translates to:
  /// **'Resend code in {time}'**
  String confirmSignUpResendIn(String time);

  /// No description provided for @confirmSignUpResent.
  ///
  /// In en, this message translates to:
  /// **'We sent you a new code.'**
  String get confirmSignUpResent;

  /// No description provided for @confirmSignUpTooMany.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Wait a few minutes and try again.'**
  String get confirmSignUpTooMany;

  /// No description provided for @authShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get authShowPassword;

  /// No description provided for @authHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get authHidePassword;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome Home'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'YOUR JOURNEY TO RADIANT SKIN'**
  String get loginSubtitle;

  /// No description provided for @loginForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get loginForgotPassword;

  /// No description provided for @loginSignIn.
  ///
  /// In en, this message translates to:
  /// **'SIGN IN'**
  String get loginSignIn;

  /// No description provided for @loginSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session has ended. Sign in again to continue; your progress on this phone is kept.'**
  String get loginSessionExpired;

  /// No description provided for @loginAccountExists.
  ///
  /// In en, this message translates to:
  /// **'This account already exists. Sign in with your username and password. If you have not confirmed your email yet, we will take you to the verification code.'**
  String get loginAccountExists;

  /// No description provided for @loginOr.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get loginOr;

  /// No description provided for @loginCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'CREATE ACCOUNT'**
  String get loginCreateAccount;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Your\nSanctuary'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your journey to beauty, balance and longevity begins here.'**
  String get registerSubtitle;

  /// No description provided for @registerFullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get registerFullNameLabel;

  /// No description provided for @registerFullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your full name'**
  String get registerFullNameHint;

  /// No description provided for @registerBirthdayLabel.
  ///
  /// In en, this message translates to:
  /// **'Birthday'**
  String get registerBirthdayLabel;

  /// No description provided for @registerBirthdayHint.
  ///
  /// In en, this message translates to:
  /// **'MM / DD / YYYY'**
  String get registerBirthdayHint;

  /// intl DateFormat pattern used to display the chosen birthday. Not user-visible text.
  ///
  /// In en, this message translates to:
  /// **'MM / dd / yyyy'**
  String get registerBirthdayFormat;

  /// No description provided for @registerErrorNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get registerErrorNameRequired;

  /// No description provided for @registerErrorBirthdayRequired.
  ///
  /// In en, this message translates to:
  /// **'Select your birthday'**
  String get registerErrorBirthdayRequired;

  /// No description provided for @registerContinue.
  ///
  /// In en, this message translates to:
  /// **'BEGIN YOUR JOURNEY'**
  String get registerContinue;

  /// No description provided for @registerHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get registerHaveAccount;

  /// No description provided for @registerLogIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get registerLogIn;

  /// No description provided for @resetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset Your\nPassword'**
  String get resetTitle;

  /// No description provided for @resetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ll help you regain access\nto your sanctuary.'**
  String get resetSubtitle;

  /// No description provided for @resetNewPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get resetNewPasswordLabel;

  /// No description provided for @resetNewPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter new password'**
  String get resetNewPasswordHint;

  /// No description provided for @resetConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get resetConfirmLabel;

  /// No description provided for @resetConfirmHint.
  ///
  /// In en, this message translates to:
  /// **'Confirm your password'**
  String get resetConfirmHint;

  /// No description provided for @resetErrorNewPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter new password'**
  String get resetErrorNewPasswordRequired;

  /// No description provided for @resetErrorConfirmRequired.
  ///
  /// In en, this message translates to:
  /// **'Confirm your password'**
  String get resetErrorConfirmRequired;

  /// No description provided for @resetErrorMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get resetErrorMismatch;

  /// No description provided for @resetButton.
  ///
  /// In en, this message translates to:
  /// **'RESET PASSWORD'**
  String get resetButton;

  /// No description provided for @resetSendCode.
  ///
  /// In en, this message translates to:
  /// **'SEND CODE'**
  String get resetSendCode;

  /// No description provided for @resetResend.
  ///
  /// In en, this message translates to:
  /// **'RESEND CODE'**
  String get resetResend;

  /// No description provided for @resetCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get resetCodeLabel;

  /// No description provided for @resetCodeHint.
  ///
  /// In en, this message translates to:
  /// **'123456'**
  String get resetCodeHint;

  /// No description provided for @resetCodeSent.
  ///
  /// In en, this message translates to:
  /// **'We sent a code to your email.'**
  String get resetCodeSent;

  /// No description provided for @resetErrorCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the code'**
  String get resetErrorCode;

  /// No description provided for @resetErrorUnconfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirm your email before resetting your password. Sign in with your username and the password you chose to enter the verification code.'**
  String get resetErrorUnconfirmed;

  /// No description provided for @resetRemember.
  ///
  /// In en, this message translates to:
  /// **'Remember your password? '**
  String get resetRemember;

  /// No description provided for @resetSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get resetSignIn;

  /// No description provided for @resetNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get resetNoAccount;

  /// No description provided for @resetCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get resetCreateAccount;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'BACK'**
  String get commonBack;

  /// No description provided for @commonNext.
  ///
  /// In en, this message translates to:
  /// **'NEXT'**
  String get commonNext;

  /// No description provided for @radiantFooter.
  ///
  /// In en, this message translates to:
  /// **'A  MORE  RADIANT  YOU  AWAITS'**
  String get radiantFooter;

  /// No description provided for @crystalDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Your crystal recommendation is symbolic and is not a medical diagnosis or a scientifically proven treatment for skin conditions.'**
  String get crystalDisclaimer;

  /// No description provided for @listeningRoomTitle.
  ///
  /// In en, this message translates to:
  /// **'The\nListening Room'**
  String get listeningRoomTitle;

  /// No description provided for @listeningRoomTagline.
  ///
  /// In en, this message translates to:
  /// **'A  SPACE  TO  LISTEN  WITHIN'**
  String get listeningRoomTagline;

  /// No description provided for @listeningRoomDescription.
  ///
  /// In en, this message translates to:
  /// **'Take a moment to connect with yourself.\nShare your needs and intentions so we can\nhelp you to create a personalized ritual\nfor your skin, body and energy.'**
  String get listeningRoomDescription;

  /// No description provided for @listeningRoomBegin.
  ///
  /// In en, this message translates to:
  /// **'BEGIN'**
  String get listeningRoomBegin;

  /// No description provided for @listeningRoomFooter.
  ///
  /// In en, this message translates to:
  /// **'LISTEN   ·   ALIGN   ·   RECEIVE'**
  String get listeningRoomFooter;

  /// No description provided for @quizHeader.
  ///
  /// In en, this message translates to:
  /// **'THE LISTENING ROOM'**
  String get quizHeader;

  /// Second header line of the quiz. Extra spaces separate the words under the tracked style.
  ///
  /// In en, this message translates to:
  /// **'A  SPACE  TO  BE  HEARD'**
  String get quizTagline;

  /// No description provided for @quizProgressSemantics.
  ///
  /// In en, this message translates to:
  /// **'Question {number} of {total}'**
  String quizProgressSemantics(int number, int total);

  /// No description provided for @quizSelectOption.
  ///
  /// In en, this message translates to:
  /// **'Select an option.'**
  String get quizSelectOption;

  /// No description provided for @ritualReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your\nRitual Is Ready'**
  String get ritualReadyTitle;

  /// No description provided for @ritualReadyBody.
  ///
  /// In en, this message translates to:
  /// **'Inspired by your unique needs and intentions, your Hikaru Lift Ritual brings together: mindful touch, crystal energy, and frequencies to guide you toward beauty, balance and inner harmony.'**
  String get ritualReadyBody;

  /// No description provided for @ritualReadyEnter.
  ///
  /// In en, this message translates to:
  /// **'ENTER YOUR RITUAL'**
  String get ritualReadyEnter;

  /// No description provided for @quizQ1Prompt.
  ///
  /// In en, this message translates to:
  /// **'What would you like to see reflected in the mirror today?'**
  String get quizQ1Prompt;

  /// No description provided for @quizQ1Instruction.
  ///
  /// In en, this message translates to:
  /// **'Select all that resonate with you'**
  String get quizQ1Instruction;

  /// No description provided for @quizQ2Prompt.
  ///
  /// In en, this message translates to:
  /// **'How does your skin feel today?'**
  String get quizQ2Prompt;

  /// No description provided for @quizQ2Instruction.
  ///
  /// In en, this message translates to:
  /// **'Listen to what your skin is telling you'**
  String get quizQ2Instruction;

  /// No description provided for @quizQ3Prompt.
  ///
  /// In en, this message translates to:
  /// **'Where does your skin need extra care?'**
  String get quizQ3Prompt;

  /// No description provided for @quizQ4Prompt.
  ///
  /// In en, this message translates to:
  /// **'Where do you notice the most facial tension?'**
  String get quizQ4Prompt;

  /// No description provided for @quizQ4Instruction.
  ///
  /// In en, this message translates to:
  /// **'Select the area you notice most'**
  String get quizQ4Instruction;

  /// No description provided for @quizQ5Prompt.
  ///
  /// In en, this message translates to:
  /// **'Which area would you like to focus?'**
  String get quizQ5Prompt;

  /// No description provided for @quizQ6Prompt.
  ///
  /// In en, this message translates to:
  /// **'How is your skin responding today?'**
  String get quizQ6Prompt;

  /// No description provided for @quizQ7Prompt.
  ///
  /// In en, this message translates to:
  /// **'How would you like to feel at the end of today\'s ritual?'**
  String get quizQ7Prompt;

  /// No description provided for @quizQ8Prompt.
  ///
  /// In en, this message translates to:
  /// **'What intention would you like to set for today\'s ritual?'**
  String get quizQ8Prompt;

  /// No description provided for @quizQ9Prompt.
  ///
  /// In en, this message translates to:
  /// **'What would you like to cultivate over the next 20 days?'**
  String get quizQ9Prompt;

  /// No description provided for @quizQ10Prompt.
  ///
  /// In en, this message translates to:
  /// **'How familiar are you with facial sculpting rituals?'**
  String get quizQ10Prompt;

  /// No description provided for @quizOptionQ1ReducePuffiness.
  ///
  /// In en, this message translates to:
  /// **'Reduce puffiness'**
  String get quizOptionQ1ReducePuffiness;

  /// No description provided for @quizOptionQ1DefineContours.
  ///
  /// In en, this message translates to:
  /// **'Define facial contours'**
  String get quizOptionQ1DefineContours;

  /// No description provided for @quizOptionQ1SmoothFineLines.
  ///
  /// In en, this message translates to:
  /// **'Smooth fine lines'**
  String get quizOptionQ1SmoothFineLines;

  /// No description provided for @quizOptionQ1RestoreGlow.
  ///
  /// In en, this message translates to:
  /// **'Restore glow/radiance'**
  String get quizOptionQ1RestoreGlow;

  /// No description provided for @quizOptionQ1DeeplyHydrate.
  ///
  /// In en, this message translates to:
  /// **'Deeply hydrate'**
  String get quizOptionQ1DeeplyHydrate;

  /// No description provided for @quizOptionQ2ComfortableBalanced.
  ///
  /// In en, this message translates to:
  /// **'Comfortable and balanced'**
  String get quizOptionQ2ComfortableBalanced;

  /// No description provided for @quizOptionQ2Tight.
  ///
  /// In en, this message translates to:
  /// **'Tight'**
  String get quizOptionQ2Tight;

  /// No description provided for @quizOptionQ2Dry.
  ///
  /// In en, this message translates to:
  /// **'Dry'**
  String get quizOptionQ2Dry;

  /// No description provided for @quizOptionQ2Oily.
  ///
  /// In en, this message translates to:
  /// **'Oily'**
  String get quizOptionQ2Oily;

  /// No description provided for @quizOptionQ2Sensitive.
  ///
  /// In en, this message translates to:
  /// **'Sensitive'**
  String get quizOptionQ2Sensitive;

  /// No description provided for @quizOptionQ3Morning.
  ///
  /// In en, this message translates to:
  /// **'In the morning'**
  String get quizOptionQ3Morning;

  /// No description provided for @quizOptionQ3AfterTravel.
  ///
  /// In en, this message translates to:
  /// **'After travel'**
  String get quizOptionQ3AfterTravel;

  /// No description provided for @quizOptionQ3LongWorkdays.
  ///
  /// In en, this message translates to:
  /// **'After long workdays'**
  String get quizOptionQ3LongWorkdays;

  /// No description provided for @quizOptionQ3HormonalChanges.
  ///
  /// In en, this message translates to:
  /// **'During hormonal changes'**
  String get quizOptionQ3HormonalChanges;

  /// No description provided for @quizOptionQ3RestlessNight.
  ///
  /// In en, this message translates to:
  /// **'After a restless night'**
  String get quizOptionQ3RestlessNight;

  /// No description provided for @quizOptionQ4Jaw.
  ///
  /// In en, this message translates to:
  /// **'Jaw'**
  String get quizOptionQ4Jaw;

  /// No description provided for @quizOptionQ4Cheeks.
  ///
  /// In en, this message translates to:
  /// **'Cheeks'**
  String get quizOptionQ4Cheeks;

  /// No description provided for @quizOptionQ4BetweenEyebrows.
  ///
  /// In en, this message translates to:
  /// **'Between eyebrows'**
  String get quizOptionQ4BetweenEyebrows;

  /// No description provided for @quizOptionQ4Forehead.
  ///
  /// In en, this message translates to:
  /// **'Forehead'**
  String get quizOptionQ4Forehead;

  /// No description provided for @quizOptionQ4Neck.
  ///
  /// In en, this message translates to:
  /// **'Neck'**
  String get quizOptionQ4Neck;

  /// No description provided for @quizOptionQ5Jawline.
  ///
  /// In en, this message translates to:
  /// **'Jawline'**
  String get quizOptionQ5Jawline;

  /// No description provided for @quizOptionQ5Cheekbones.
  ///
  /// In en, this message translates to:
  /// **'Cheekbones'**
  String get quizOptionQ5Cheekbones;

  /// No description provided for @quizOptionQ5Neck.
  ///
  /// In en, this message translates to:
  /// **'Neck'**
  String get quizOptionQ5Neck;

  /// No description provided for @quizOptionQ5EyeArea.
  ///
  /// In en, this message translates to:
  /// **'Eye area'**
  String get quizOptionQ5EyeArea;

  /// No description provided for @quizOptionQ5OverallHarmony.
  ///
  /// In en, this message translates to:
  /// **'Overall facial harmony'**
  String get quizOptionQ5OverallHarmony;

  /// No description provided for @quizOptionQ6CalmBalanced.
  ///
  /// In en, this message translates to:
  /// **'Calm and balanced'**
  String get quizOptionQ6CalmBalanced;

  /// No description provided for @quizOptionQ6SlightlySensitive.
  ///
  /// In en, this message translates to:
  /// **'Slightly sensitive'**
  String get quizOptionQ6SlightlySensitive;

  /// No description provided for @quizOptionQ6RedIrritated.
  ///
  /// In en, this message translates to:
  /// **'Red or irritated'**
  String get quizOptionQ6RedIrritated;

  /// No description provided for @quizOptionQ6ActiveBreakout.
  ///
  /// In en, this message translates to:
  /// **'Experiencing an active breakout'**
  String get quizOptionQ6ActiveBreakout;

  /// No description provided for @quizOptionQ6RecoveringTreatment.
  ///
  /// In en, this message translates to:
  /// **'Recovering from a cosmetic treatment'**
  String get quizOptionQ6RecoveringTreatment;

  /// No description provided for @quizOptionQ7MoreSculpted.
  ///
  /// In en, this message translates to:
  /// **'More sculpted'**
  String get quizOptionQ7MoreSculpted;

  /// No description provided for @quizOptionQ7MoreRadiant.
  ///
  /// In en, this message translates to:
  /// **'More radiant'**
  String get quizOptionQ7MoreRadiant;

  /// No description provided for @quizOptionQ7Refreshed.
  ///
  /// In en, this message translates to:
  /// **'Refreshed'**
  String get quizOptionQ7Refreshed;

  /// No description provided for @quizOptionQ7DeeplyRelaxed.
  ///
  /// In en, this message translates to:
  /// **'Deeply relaxed'**
  String get quizOptionQ7DeeplyRelaxed;

  /// No description provided for @quizOptionQ7Grounded.
  ///
  /// In en, this message translates to:
  /// **'Grounded'**
  String get quizOptionQ7Grounded;

  /// No description provided for @quizOptionQ8Clarity.
  ///
  /// In en, this message translates to:
  /// **'Clarity'**
  String get quizOptionQ8Clarity;

  /// No description provided for @quizOptionQ8Harmony.
  ///
  /// In en, this message translates to:
  /// **'Harmony'**
  String get quizOptionQ8Harmony;

  /// No description provided for @quizOptionQ8Grounding.
  ///
  /// In en, this message translates to:
  /// **'Grounding'**
  String get quizOptionQ8Grounding;

  /// No description provided for @quizOptionQ8Protection.
  ///
  /// In en, this message translates to:
  /// **'Protection'**
  String get quizOptionQ8Protection;

  /// No description provided for @quizOptionQ8Vitality.
  ///
  /// In en, this message translates to:
  /// **'Vitality'**
  String get quizOptionQ8Vitality;

  /// No description provided for @quizOptionQ9ClarityRenewal.
  ///
  /// In en, this message translates to:
  /// **'Clarity and renewal'**
  String get quizOptionQ9ClarityRenewal;

  /// No description provided for @quizOptionQ9BalanceHarmony.
  ///
  /// In en, this message translates to:
  /// **'Balance and harmony'**
  String get quizOptionQ9BalanceHarmony;

  /// No description provided for @quizOptionQ9GroundingProtection.
  ///
  /// In en, this message translates to:
  /// **'Grounding and protection'**
  String get quizOptionQ9GroundingProtection;

  /// No description provided for @quizOptionQ9VitalityConfidence.
  ///
  /// In en, this message translates to:
  /// **'Vitality and confidence'**
  String get quizOptionQ9VitalityConfidence;

  /// No description provided for @quizOptionQ10FirstRitual.
  ///
  /// In en, this message translates to:
  /// **'Today is my very first ritual'**
  String get quizOptionQ10FirstRitual;

  /// No description provided for @quizOptionQ10ExploredFewTimes.
  ///
  /// In en, this message translates to:
  /// **'I\'ve explored it a few times'**
  String get quizOptionQ10ExploredFewTimes;

  /// No description provided for @quizOptionQ10Routine.
  ///
  /// In en, this message translates to:
  /// **'It is part of my regular routine'**
  String get quizOptionQ10Routine;

  /// No description provided for @commonContinue.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE'**
  String get commonContinue;

  /// No description provided for @commonPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get commonPlay;

  /// No description provided for @commonPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get commonPause;

  /// No description provided for @commonExit.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get commonExit;

  /// No description provided for @mirrorGardenEyebrow.
  ///
  /// In en, this message translates to:
  /// **'THE MIRROR GARDEN'**
  String get mirrorGardenEyebrow;

  /// No description provided for @mirrorGardenTitle.
  ///
  /// In en, this message translates to:
  /// **'Capture your beginning.'**
  String get mirrorGardenTitle;

  /// No description provided for @mirrorGardenSkip.
  ///
  /// In en, this message translates to:
  /// **'SKIP FOR NOW'**
  String get mirrorGardenSkip;

  /// No description provided for @mirrorGardenUpload.
  ///
  /// In en, this message translates to:
  /// **'UPLOAD A PHOTO'**
  String get mirrorGardenUpload;

  /// No description provided for @mirrorGardenOptional.
  ///
  /// In en, this message translates to:
  /// **'(Optional)'**
  String get mirrorGardenOptional;

  /// No description provided for @mirrorGardenHint.
  ///
  /// In en, this message translates to:
  /// **'Take a photo to create a personal record of your 30-day Hikaru journey and observe your skin\'s evolution over time.\nYour photo is for your personal reflection.'**
  String get mirrorGardenHint;

  /// No description provided for @mirrorTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'TAKE A PHOTO'**
  String get mirrorTakePhoto;

  /// No description provided for @mirrorTakePhotoSemantics.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get mirrorTakePhotoSemantics;

  /// No description provided for @mirrorPhotoPreviewSemantics.
  ///
  /// In en, this message translates to:
  /// **'Your face photo preview'**
  String get mirrorPhotoPreviewSemantics;

  /// No description provided for @mirrorPhotoError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the camera or photos. Check permissions and try again.'**
  String get mirrorPhotoError;

  /// No description provided for @mirrorCameraHint.
  ///
  /// In en, this message translates to:
  /// **'SWIPE UP TO TAKE THE PHOTO'**
  String get mirrorCameraHint;

  /// No description provided for @mirrorCameraFrame.
  ///
  /// In en, this message translates to:
  /// **'Center your face'**
  String get mirrorCameraFrame;

  /// No description provided for @mirrorCameraCaptureSemantics.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get mirrorCameraCaptureSemantics;

  /// No description provided for @mirrorCameraCloseSemantics.
  ///
  /// In en, this message translates to:
  /// **'Close camera'**
  String get mirrorCameraCloseSemantics;

  /// No description provided for @resonanceChamberTitle.
  ///
  /// In en, this message translates to:
  /// **'THE RESONANCE CHAMBER'**
  String get resonanceChamberTitle;

  /// No description provided for @resonanceRevealTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Hikaru Journey'**
  String get resonanceRevealTitle;

  /// No description provided for @resonanceRevealSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Has Been Revealed'**
  String get resonanceRevealSubtitle;

  /// No description provided for @resonanceMissingCrystal.
  ///
  /// In en, this message translates to:
  /// **'Complete the Listening Garden to receive your crystal and personalized protocol.'**
  String get resonanceMissingCrystal;

  /// No description provided for @resonanceYourCrystal.
  ///
  /// In en, this message translates to:
  /// **'YOUR CRYSTAL'**
  String get resonanceYourCrystal;

  /// No description provided for @resonanceAssignedCrystalSemantics.
  ///
  /// In en, this message translates to:
  /// **'Assigned crystal {crystal}'**
  String resonanceAssignedCrystalSemantics(String crystal);

  /// No description provided for @resonanceRecommendedProtocol.
  ///
  /// In en, this message translates to:
  /// **'YOUR RECOMMENDED PROTOCOL'**
  String get resonanceRecommendedProtocol;

  /// No description provided for @resonanceProtocolCrystal.
  ///
  /// In en, this message translates to:
  /// **'Crystal'**
  String get resonanceProtocolCrystal;

  /// No description provided for @resonanceProtocolIntention.
  ///
  /// In en, this message translates to:
  /// **'Intention'**
  String get resonanceProtocolIntention;

  /// No description provided for @resonanceProtocolSkinFocus.
  ///
  /// In en, this message translates to:
  /// **'Skin-care focus'**
  String get resonanceProtocolSkinFocus;

  /// No description provided for @resonanceProtocolFacialRitual.
  ///
  /// In en, this message translates to:
  /// **'Recommended facial ritual'**
  String get resonanceProtocolFacialRitual;

  /// No description provided for @resonanceProtocolDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get resonanceProtocolDuration;

  /// No description provided for @resonanceProtocolTemple.
  ///
  /// In en, this message translates to:
  /// **'Temple'**
  String get resonanceProtocolTemple;

  /// No description provided for @resonanceProtocolHeadline.
  ///
  /// In en, this message translates to:
  /// **'This Is Your Protocol\nFor The Next 30 Days'**
  String get resonanceProtocolHeadline;

  /// No description provided for @resonanceCrystalTouchHint.
  ///
  /// In en, this message translates to:
  /// **'Touch the crystal to feel its light'**
  String get resonanceCrystalTouchHint;

  /// No description provided for @resonanceDailyRitual.
  ///
  /// In en, this message translates to:
  /// **'Your Daily Ritual'**
  String get resonanceDailyRitual;

  /// No description provided for @resonanceStepMerkaba.
  ///
  /// In en, this message translates to:
  /// **'Merkaba'**
  String get resonanceStepMerkaba;

  /// No description provided for @resonanceStepMerkabaDetail.
  ///
  /// In en, this message translates to:
  /// **'5 min'**
  String get resonanceStepMerkabaDetail;

  /// No description provided for @resonanceStepFacial.
  ///
  /// In en, this message translates to:
  /// **'Facial ritual'**
  String get resonanceStepFacial;

  /// No description provided for @resonanceStepBody.
  ///
  /// In en, this message translates to:
  /// **'Body ritual'**
  String get resonanceStepBody;

  /// No description provided for @resonanceStepCrystal.
  ///
  /// In en, this message translates to:
  /// **'Crystal & cymatics'**
  String get resonanceStepCrystal;

  /// No description provided for @resonanceStepCrystalDetail.
  ///
  /// In en, this message translates to:
  /// **'Crystal Roller'**
  String get resonanceStepCrystalDetail;

  /// No description provided for @resonanceEnterSanctuary.
  ///
  /// In en, this message translates to:
  /// **'ENTER MY HIKARU SANCTUARY'**
  String get resonanceEnterSanctuary;

  /// No description provided for @resonanceYourFrequency.
  ///
  /// In en, this message translates to:
  /// **'YOUR FREQUENCY'**
  String get resonanceYourFrequency;

  /// No description provided for @resonanceYourCymaticSignature.
  ///
  /// In en, this message translates to:
  /// **'YOUR CYMATIC\nSIGNATURE'**
  String get resonanceYourCymaticSignature;

  /// No description provided for @resonanceCymaticSignatureSemantics.
  ///
  /// In en, this message translates to:
  /// **'Your cymatic signature'**
  String get resonanceCymaticSignatureSemantics;

  /// No description provided for @resonanceYourRitual.
  ///
  /// In en, this message translates to:
  /// **'YOUR RITUAL'**
  String get resonanceYourRitual;

  /// No description provided for @resonanceStepRegulationName.
  ///
  /// In en, this message translates to:
  /// **'Regulation'**
  String get resonanceStepRegulationName;

  /// No description provided for @resonanceStepRegulationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The Merkaba Room'**
  String get resonanceStepRegulationSubtitle;

  /// No description provided for @resonanceStepGuaShaName.
  ///
  /// In en, this message translates to:
  /// **'Gua Sha'**
  String get resonanceStepGuaShaName;

  /// No description provided for @resonanceStepGuaShaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Physical Massage'**
  String get resonanceStepGuaShaSubtitle;

  /// No description provided for @resonanceStepIntegrationName.
  ///
  /// In en, this message translates to:
  /// **'Frequency & Cymatics Integration'**
  String get resonanceStepIntegrationName;

  /// No description provided for @resonanceStepIntegrationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Closing Integration'**
  String get resonanceStepIntegrationSubtitle;

  /// No description provided for @crystalSceneSemanticsDefault.
  ///
  /// In en, this message translates to:
  /// **'Your crystal in the garden'**
  String get crystalSceneSemanticsDefault;

  /// No description provided for @crystalSceneSemantics.
  ///
  /// In en, this message translates to:
  /// **'{crystal} crystal'**
  String crystalSceneSemantics(String crystal);

  /// No description provided for @cymaticSemantics.
  ///
  /// In en, this message translates to:
  /// **'Cymatic'**
  String get cymaticSemantics;

  /// No description provided for @crystalChoose.
  ///
  /// In en, this message translates to:
  /// **'CHOOSE THIS CRYSTAL'**
  String get crystalChoose;

  /// No description provided for @crystalIsYours.
  ///
  /// In en, this message translates to:
  /// **'YOUR CRYSTAL'**
  String get crystalIsYours;

  /// No description provided for @crystalIsYoursSemantics.
  ///
  /// In en, this message translates to:
  /// **'{crystal} is your crystal'**
  String crystalIsYoursSemantics(String crystal);

  /// No description provided for @crystalChosenSnackbar.
  ///
  /// In en, this message translates to:
  /// **'{crystal} is now your crystal.'**
  String crystalChosenSnackbar(String crystal);

  /// No description provided for @crystalTextName.
  ///
  /// In en, this message translates to:
  /// **'{crystal, select, whiteQuartz{WHITE QUARTZ} jade{JADE} obsidian{OBSIDIAN} redJasper{RED JASPER} other{}}'**
  String crystalTextName(String crystal);

  /// No description provided for @crystalTextTemple.
  ///
  /// In en, this message translates to:
  /// **'{crystal, select, whiteQuartz{Temple of Illumination} jade{Temple of Harmony} obsidian{Temple of Transformation} redJasper{Temple of Vitality} other{}}'**
  String crystalTextTemple(String crystal);

  /// No description provided for @crystalTextProtocol.
  ///
  /// In en, this message translates to:
  /// **'{crystal, select, whiteQuartz{Quartz Illumination Protocol} jade{Jade Harmony Protocol} obsidian{Obsidian Transformation Protocol} redJasper{Jasper Vitality Protocol} other{}}'**
  String crystalTextProtocol(String crystal);

  /// No description provided for @crystalTextFrequency.
  ///
  /// In en, this message translates to:
  /// **'{crystal, select, whiteQuartz{Cellular Coherence Frequency • 528 Hz} jade{528 Hz} obsidian{528 Hz} redJasper{Vitality & Vascular Flow Frequency • 639 Hz} other{}}'**
  String crystalTextFrequency(String crystal);

  /// No description provided for @crystalTextFrequencyDetail.
  ///
  /// In en, this message translates to:
  /// **'{crystal, select, whiteQuartz{Energy amplification & cellular coherence} jade{Heart coherence, love & balance} obsidian{Transformation, repair, deep healing & protection} redJasper{Activates metabolic & vascular flow} other{}}'**
  String crystalTextFrequencyDetail(String crystal);

  /// No description provided for @crystalTextFrequencyTagline.
  ///
  /// In en, this message translates to:
  /// **'{crystal, select, whiteQuartz{Cellular Coherence • Illumination • Expansion} jade{Heart Coherence • Love • Balance} obsidian{Deep Detox • Transformation • Protection} redJasper{Metabolic Flow • Vitality • Grounding} other{}}'**
  String crystalTextFrequencyTagline(String crystal);

  /// No description provided for @crystalTextPurpose.
  ///
  /// In en, this message translates to:
  /// **'{crystal, select, whiteQuartz{Cellular biohacking, longevity, mental clarity and expansion of consciousness.} jade{Nervous system regulation, emotional balance, recovery and deep calm.} obsidian{Release of stagnant emotions (anger, stress, guilt), protection and detoxification.} redJasper{Vitality, physical strength, metabolic flow and grounding.} other{}}'**
  String crystalTextPurpose(String crystal);

  /// No description provided for @crystalTextSkinBenefit.
  ///
  /// In en, this message translates to:
  /// **'{crystal, select, whiteQuartz{Amplifies cellular energy, enhancing luminosity and your natural inner glow.} jade{Soothes irritation and supports skin balance and health.} obsidian{Supports intensive sculpting, drainage and skin renewal.} redJasper{Awakens circulation, strength and resilience of facial and body tissues.} other{}}'**
  String crystalTextSkinBenefit(String crystal);

  /// No description provided for @crystalTextMeridians.
  ///
  /// In en, this message translates to:
  /// **'{crystal, select, whiteQuartz{Kidney · Governing Vessel} jade{Heart · Pericardium · Lung} obsidian{Liver · Gallbladder · Heart} redJasper{Spleen · Stomach} other{}}'**
  String crystalTextMeridians(String crystal);

  /// No description provided for @crystalTextEnvironment.
  ///
  /// In en, this message translates to:
  /// **'{crystal, select, whiteQuartz{A crystalline temple of white light, sacred geometry and DNA activation.} jade{An emerald temple surrounded by nature, reflective water and green energy currents.} obsidian{Volcanic landscapes, temples of black crystal and sacred fire.} redJasper{Earth and fire elements with golden-red currents of energy.} other{}}'**
  String crystalTextEnvironment(String crystal);

  /// No description provided for @crystalTextSymbolicTitle.
  ///
  /// In en, this message translates to:
  /// **'{crystal, select, whiteQuartz{The Light of Clarity} jade{The Garden of Harmony} obsidian{The Mirror of the Unseen} redJasper{The Earth of Vitality} other{}}'**
  String crystalTextSymbolicTitle(String crystal);

  /// No description provided for @crystalTextRevelation.
  ///
  /// In en, this message translates to:
  /// **'{crystal, select, whiteQuartz{Your answers point toward clarity and renewal. White Quartz invites you to clear mental noise, welcome illumination, and restore your natural radiance.} jade{Your answers suggest a need for gentleness and balance. Jade invites you to soften, return to harmony, and care for your skin with mindful presence.} obsidian{Your answers suggest this may be a moment for deeper reflection. Obsidian invites you to look beyond the surface, listen to yourself, and create space for understanding.} redJasper{Your answers speak to grounding and renewed strength. Red Jasper invites you to reconnect with your body, release heaviness, and restore vitality.} other{}}'**
  String crystalTextRevelation(String crystal);

  /// No description provided for @crystalTextBenefitTitle.
  ///
  /// In en, this message translates to:
  /// **'{id, select, whiteQuartz0{Cellular Biohacking} whiteQuartz1{Mental Clarity} whiteQuartz2{Luminosity & Glow} whiteQuartz3{Energetic Alignment} whiteQuartz4{Daily Habit Rhythm} jade0{Nervous System Regulation} jade1{Heart-Mind Coherence} jade2{Lymphatic Balance} jade3{Natural Radiance} jade4{Daily Habit Rhythm} obsidian0{Emotional Release} obsidian1{Deep Sculpt & Detox} obsidian2{Cellular Renewal} obsidian3{Energetic Protection} obsidian4{Daily Habit Rhythm} redJasper0{Metabolic & Vascular Flow} redJasper1{Physical Grounding} redJasper2{Tissue Resilience} redJasper3{Vital Energy Activation} redJasper4{Daily Habit Rhythm} other{}}'**
  String crystalTextBenefitTitle(String id);

  /// No description provided for @crystalTextBenefitDetail.
  ///
  /// In en, this message translates to:
  /// **'{id, select, whiteQuartz0{Supports regeneration and healthy cellular aging} whiteQuartz1{Expands consciousness and elevates focus} whiteQuartz2{Amplifies skin energy and inner radiance} whiteQuartz3{Harmonizes kidney and governing vessel meridians} whiteQuartz4{Builds a transformative 30-day ritual rhythm} jade0{Calms stress and restores deep inner balance} jade1{Promotes emotional harmony and heart connection} jade2{Calms inflammation and supports healthy skin tone} jade3{Enhances natural glow and overall skin wellness} jade4{Deepens consistency and long-term vitality} obsidian0{Transforms stress, guilt, and stagnant emotions} obsidian1{Promotes intense lymphatic fluid drainage} obsidian2{Releases stagnant energy and invites restoration} obsidian3{Shields and harmonizes liver and gallbladder pathways} obsidian4{Anchors a profound 30-day transformation practice} redJasper0{Awakens circulation and facial blood flow} redJasper1{Anchors energy and restores physical stamina} redJasper2{Enhances skin firmness and muscle tone} redJasper3{Stimulates spleen and stomach energy channels} redJasper4{Sustains daily strength and long-term resilience} other{}}'**
  String crystalTextBenefitDetail(String id);

  /// No description provided for @recIntentionSelfAwareness.
  ///
  /// In en, this message translates to:
  /// **'Self-awareness and reflection'**
  String get recIntentionSelfAwareness;

  /// No description provided for @recIntentionMentalClarity.
  ///
  /// In en, this message translates to:
  /// **'Mental clarity and radiance'**
  String get recIntentionMentalClarity;

  /// No description provided for @recIntentionCalmComfort.
  ///
  /// In en, this message translates to:
  /// **'Calm, comfort, and mindful skin care'**
  String get recIntentionCalmComfort;

  /// No description provided for @recIntentionVitality.
  ///
  /// In en, this message translates to:
  /// **'Vitality and reconnection with the body'**
  String get recIntentionVitality;

  /// No description provided for @recIntentionInnerIllumination.
  ///
  /// In en, this message translates to:
  /// **'Clarity and inner illumination'**
  String get recIntentionInnerIllumination;

  /// No description provided for @recIntentionHarmony.
  ///
  /// In en, this message translates to:
  /// **'Harmony and gentle balance'**
  String get recIntentionHarmony;

  /// No description provided for @recIntentionGrounding.
  ///
  /// In en, this message translates to:
  /// **'Grounding and inner strength'**
  String get recIntentionGrounding;

  /// No description provided for @recSkinFocusSoothing.
  ///
  /// In en, this message translates to:
  /// **'Soothing comfort and calming facial care'**
  String get recSkinFocusSoothing;

  /// No description provided for @recSkinFocusHydration.
  ///
  /// In en, this message translates to:
  /// **'Hydration and gentle facial care'**
  String get recSkinFocusHydration;

  /// No description provided for @recSkinFocusLift.
  ///
  /// In en, this message translates to:
  /// **'Lift, firmness, and depuffing support'**
  String get recSkinFocusLift;

  /// No description provided for @recSkinFocusRadiance.
  ///
  /// In en, this message translates to:
  /// **'Radiance and renewed vitality'**
  String get recSkinFocusRadiance;

  /// No description provided for @recRitualSoothing.
  ///
  /// In en, this message translates to:
  /// **'Soothing Comfort Protocol'**
  String get recRitualSoothing;

  /// No description provided for @recRitualHydration.
  ///
  /// In en, this message translates to:
  /// **'Hydration Protocol'**
  String get recRitualHydration;

  /// No description provided for @recRitualLift.
  ///
  /// In en, this message translates to:
  /// **'Lift & Sculpt Protocol'**
  String get recRitualLift;

  /// No description provided for @recRitualRadiance.
  ///
  /// In en, this message translates to:
  /// **'Radiance Protocol'**
  String get recRitualRadiance;

  /// No description provided for @recDuration.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{1 minute} other{{minutes} minutes}}'**
  String recDuration(int minutes);

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navJourney.
  ///
  /// In en, this message translates to:
  /// **'Journey'**
  String get navJourney;

  /// No description provided for @navLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get navLibrary;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @navSanctuary.
  ///
  /// In en, this message translates to:
  /// **'Sanctuary'**
  String get navSanctuary;

  /// No description provided for @homeGardenTitle.
  ///
  /// In en, this message translates to:
  /// **'THE HARMONY GARDEN'**
  String get homeGardenTitle;

  /// No description provided for @homeGardenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your Journey Begins Within'**
  String get homeGardenSubtitle;

  /// No description provided for @ritualStepMerkaba.
  ///
  /// In en, this message translates to:
  /// **'Merkaba'**
  String get ritualStepMerkaba;

  /// No description provided for @ritualStepFacial.
  ///
  /// In en, this message translates to:
  /// **'Facial ritual'**
  String get ritualStepFacial;

  /// No description provided for @ritualStepBody.
  ///
  /// In en, this message translates to:
  /// **'Body ritual'**
  String get ritualStepBody;

  /// No description provided for @ritualStepCrystal.
  ///
  /// In en, this message translates to:
  /// **'Crystal & cymatics'**
  String get ritualStepCrystal;

  /// No description provided for @homeProgressCongrats.
  ///
  /// In en, this message translates to:
  /// **'Congratulations, you reached day {day}!'**
  String homeProgressCongrats(int day);

  /// No description provided for @homeProgressDay.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of {total}'**
  String homeProgressDay(int day, int total);

  /// No description provided for @homeProgressPending.
  ///
  /// In en, this message translates to:
  /// **'Still waiting for you today:'**
  String get homeProgressPending;

  /// No description provided for @homeProgressPendingStepSemantics.
  ///
  /// In en, this message translates to:
  /// **'Pending today: {step}'**
  String homeProgressPendingStepSemantics(String step);

  /// No description provided for @celebrationStepTitle.
  ///
  /// In en, this message translates to:
  /// **'Well done'**
  String get celebrationStepTitle;

  /// No description provided for @celebrationStepBody.
  ///
  /// In en, this message translates to:
  /// **'Completed today: {step}.'**
  String celebrationStepBody(String step);

  /// No description provided for @celebrationNextStep.
  ///
  /// In en, this message translates to:
  /// **'Next: {step}'**
  String celebrationNextStep(String step);

  /// No description provided for @celebrationDayTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s ritual is complete'**
  String get celebrationDayTitle;

  /// No description provided for @celebrationDayBody.
  ///
  /// In en, this message translates to:
  /// **'Congratulations, you completed day {day} of {total}. Your light grows a little more every day.'**
  String celebrationDayBody(int day, int total);

  /// No description provided for @celebrationContinue.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE'**
  String get celebrationContinue;

  /// No description provided for @celebrationLibraryEyebrow.
  ///
  /// In en, this message translates to:
  /// **'FROM THE LIBRARY'**
  String get celebrationLibraryEyebrow;

  /// No description provided for @celebrationLibraryMerkaba.
  ///
  /// In en, this message translates to:
  /// **'Explore the meaning of the Merkaba'**
  String get celebrationLibraryMerkaba;

  /// No description provided for @celebrationLibraryFacial.
  ///
  /// In en, this message translates to:
  /// **'Discover the science behind your facial ritual'**
  String get celebrationLibraryFacial;

  /// No description provided for @celebrationLibraryBody.
  ///
  /// In en, this message translates to:
  /// **'Discover how your body ritual works'**
  String get celebrationLibraryBody;

  /// No description provided for @celebrationLibraryCrystal.
  ///
  /// In en, this message translates to:
  /// **'Explore the meaning of your crystal'**
  String get celebrationLibraryCrystal;

  /// No description provided for @homeProgressDone.
  ///
  /// In en, this message translates to:
  /// **'Today\'s ritual is complete.'**
  String get homeProgressDone;

  /// No description provided for @homeProgressStreak.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day in a row} other{{count} days in a row}}'**
  String homeProgressStreak(int count);

  /// No description provided for @homeProgressSeeHistory.
  ///
  /// In en, this message translates to:
  /// **'SEE HISTORY'**
  String get homeProgressSeeHistory;

  /// No description provided for @homeThanks1.
  ///
  /// In en, this message translates to:
  /// **'Thank you for showing up for yourself today.'**
  String get homeThanks1;

  /// No description provided for @homeThanks2.
  ///
  /// In en, this message translates to:
  /// **'Your light grew a little more today. Rest well.'**
  String get homeThanks2;

  /// No description provided for @homeThanks3.
  ///
  /// In en, this message translates to:
  /// **'Every ritual is an act of self-love. Well done.'**
  String get homeThanks3;

  /// No description provided for @homeThanks4.
  ///
  /// In en, this message translates to:
  /// **'Your skin and your energy thank you. See you tomorrow.'**
  String get homeThanks4;

  /// No description provided for @homeThanks5.
  ///
  /// In en, this message translates to:
  /// **'Consistency is your glow. Keep shining.'**
  String get homeThanks5;

  /// No description provided for @homeThanksWeekOne.
  ///
  /// In en, this message translates to:
  /// **'One week of rituals. Your new habit is taking root.'**
  String get homeThanksWeekOne;

  /// No description provided for @homeThanksWeekTwo.
  ///
  /// In en, this message translates to:
  /// **'Two weeks of care. Your glow is becoming visible.'**
  String get homeThanksWeekTwo;

  /// No description provided for @homeThanksWeekThree.
  ///
  /// In en, this message translates to:
  /// **'Three weeks. This ritual is now part of you.'**
  String get homeThanksWeekThree;

  /// No description provided for @homeThanksCycleComplete.
  ///
  /// In en, this message translates to:
  /// **'You completed your 30-day journey. Thank you for trusting the process.'**
  String get homeThanksCycleComplete;

  /// No description provided for @homeProgressTodayCount.
  ///
  /// In en, this message translates to:
  /// **'{count}/4 TODAY'**
  String homeProgressTodayCount(int count);

  /// No description provided for @homeProgressShortMerkaba.
  ///
  /// In en, this message translates to:
  /// **'Merkaba'**
  String get homeProgressShortMerkaba;

  /// No description provided for @homeProgressShortFace.
  ///
  /// In en, this message translates to:
  /// **'Face'**
  String get homeProgressShortFace;

  /// No description provided for @homeProgressShortBody.
  ///
  /// In en, this message translates to:
  /// **'Body'**
  String get homeProgressShortBody;

  /// No description provided for @homeProgressShortCrystal.
  ///
  /// In en, this message translates to:
  /// **'Crystal'**
  String get homeProgressShortCrystal;

  /// No description provided for @homeProgressCompletedStepSemantics.
  ///
  /// In en, this message translates to:
  /// **'Completed today: {step}'**
  String homeProgressCompletedStepSemantics(String step);

  /// No description provided for @homeProgressYesterdayComplete.
  ///
  /// In en, this message translates to:
  /// **'Yesterday\'s ritual was complete'**
  String get homeProgressYesterdayComplete;

  /// No description provided for @homeProgressYesterdayMissing.
  ///
  /// In en, this message translates to:
  /// **'Yesterday missing: {steps}'**
  String homeProgressYesterdayMissing(String steps);

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'YOUR RITUAL HISTORY'**
  String get historyTitle;

  /// No description provided for @historySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap a day to see what you completed.'**
  String get historySubtitle;

  /// No description provided for @historyLegendComplete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get historyLegendComplete;

  /// No description provided for @historyLegendPartial.
  ///
  /// In en, this message translates to:
  /// **'Partial'**
  String get historyLegendPartial;

  /// No description provided for @historyLegendNone.
  ///
  /// In en, this message translates to:
  /// **'Not done'**
  String get historyLegendNone;

  /// No description provided for @historyDayTitle.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String historyDayTitle(int day);

  /// No description provided for @historyUpcoming.
  ///
  /// In en, this message translates to:
  /// **'This day has not arrived yet.'**
  String get historyUpcoming;

  /// No description provided for @historyStepDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get historyStepDone;

  /// No description provided for @historyStepPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get historyStepPending;

  /// No description provided for @historyCompletedDays.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} days complete'**
  String historyCompletedDays(int count, int total);

  /// No description provided for @historyNoCycle.
  ///
  /// In en, this message translates to:
  /// **'Your history appears once you begin your first ritual.'**
  String get historyNoCycle;

  /// No description provided for @cycleEndTitle.
  ///
  /// In en, this message translates to:
  /// **'You completed your\n30-day journey'**
  String get cycleEndTitle;

  /// No description provided for @cycleEndSummary.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} days with your full ritual. How would you like to continue?'**
  String cycleEndSummary(int count, int total);

  /// No description provided for @cycleEndRepeatTest.
  ///
  /// In en, this message translates to:
  /// **'REPEAT THE TEST'**
  String get cycleEndRepeatTest;

  /// No description provided for @cycleEndChooseCrystal.
  ///
  /// In en, this message translates to:
  /// **'CHOOSE A NEW CRYSTAL'**
  String get cycleEndChooseCrystal;

  /// No description provided for @cycleEndLater.
  ///
  /// In en, this message translates to:
  /// **'Decide later'**
  String get cycleEndLater;

  /// No description provided for @homeYourCrystal.
  ///
  /// In en, this message translates to:
  /// **'YOUR CRYSTAL'**
  String get homeYourCrystal;

  /// No description provided for @homeYourCrystalSemantics.
  ///
  /// In en, this message translates to:
  /// **'Your crystal'**
  String get homeYourCrystalSemantics;

  /// No description provided for @homeYourCrystalNamedSemantics.
  ///
  /// In en, this message translates to:
  /// **'Your crystal {crystal}'**
  String homeYourCrystalNamedSemantics(String crystal);

  /// No description provided for @homeLibrary.
  ///
  /// In en, this message translates to:
  /// **'LIBRARY'**
  String get homeLibrary;

  /// No description provided for @homeLibrarySemantics.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get homeLibrarySemantics;

  /// No description provided for @homeRitualBody.
  ///
  /// In en, this message translates to:
  /// **'HIKARU RITUAL\nBODY'**
  String get homeRitualBody;

  /// No description provided for @homeRitualBodySemantics.
  ///
  /// In en, this message translates to:
  /// **'Hikaru Ritual Body'**
  String get homeRitualBodySemantics;

  /// No description provided for @homeRitualFace.
  ///
  /// In en, this message translates to:
  /// **'HIKARU RITUAL\nFACE'**
  String get homeRitualFace;

  /// No description provided for @homeRitualFaceSemantics.
  ///
  /// In en, this message translates to:
  /// **'Hikaru Ritual Face'**
  String get homeRitualFaceSemantics;

  /// No description provided for @templesTitle.
  ///
  /// In en, this message translates to:
  /// **'THE FOUR TEMPLES'**
  String get templesTitle;

  /// No description provided for @templesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Four paths. One transformation.'**
  String get templesSubtitle;

  /// No description provided for @templesChoose.
  ///
  /// In en, this message translates to:
  /// **'CHOOSE YOUR TEMPLE'**
  String get templesChoose;

  /// No description provided for @templesRecommended.
  ///
  /// In en, this message translates to:
  /// **'RECOMMENDED'**
  String get templesRecommended;

  /// No description provided for @templesSelected.
  ///
  /// In en, this message translates to:
  /// **'SELECTED'**
  String get templesSelected;

  /// No description provided for @templesSemanticsRecommended.
  ///
  /// In en, this message translates to:
  /// **'recommended for you'**
  String get templesSemanticsRecommended;

  /// No description provided for @templesSemanticsSelected.
  ///
  /// In en, this message translates to:
  /// **'currently selected'**
  String get templesSemanticsSelected;

  /// No description provided for @commonDayOfTotal.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of {total}'**
  String commonDayOfTotal(int day, int total);

  /// No description provided for @journeyTitle.
  ///
  /// In en, this message translates to:
  /// **'JOURNEY'**
  String get journeyTitle;

  /// No description provided for @journeySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your 30-day evolution'**
  String get journeySubtitle;

  /// No description provided for @journeyCaption.
  ///
  /// In en, this message translates to:
  /// **'Small daily rituals. Profound transformation.'**
  String get journeyCaption;

  /// No description provided for @journeyChooseCrystal.
  ///
  /// In en, this message translates to:
  /// **'Choose your crystal'**
  String get journeyChooseCrystal;

  /// No description provided for @journeyActiveCrystalSemantics.
  ///
  /// In en, this message translates to:
  /// **'Your active crystal, {crystal}'**
  String journeyActiveCrystalSemantics(String crystal);

  /// No description provided for @journeyActiveCrystalLabel.
  ///
  /// In en, this message translates to:
  /// **'YOUR ACTIVE CRYSTAL'**
  String get journeyActiveCrystalLabel;

  /// No description provided for @journeyChooseTemple.
  ///
  /// In en, this message translates to:
  /// **'Choose your temple'**
  String get journeyChooseTemple;

  /// No description provided for @journeyChooseTempleHint.
  ///
  /// In en, this message translates to:
  /// **'Select a crystal to begin your 30-day resonance.'**
  String get journeyChooseTempleHint;

  /// No description provided for @journeyStreakTitle.
  ///
  /// In en, this message translates to:
  /// **'DAILY STREAK'**
  String get journeyStreakTitle;

  /// No description provided for @journeyStreakDaysInARow.
  ///
  /// In en, this message translates to:
  /// **'Days in a row'**
  String get journeyStreakDaysInARow;

  /// No description provided for @journeyPhotosTitle.
  ///
  /// In en, this message translates to:
  /// **'PROGRESS PHOTOS'**
  String get journeyPhotosTitle;

  /// No description provided for @journeyPhotosViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get journeyPhotosViewAll;

  /// No description provided for @journeyPhotosViewAllSemantics.
  ///
  /// In en, this message translates to:
  /// **'View all progress photos'**
  String get journeyPhotosViewAllSemantics;

  /// No description provided for @journeyPhotosSubtitle.
  ///
  /// In en, this message translates to:
  /// **'See your evolution over time'**
  String get journeyPhotosSubtitle;

  /// No description provided for @journeyPhotoDay.
  ///
  /// In en, this message translates to:
  /// **'DAY {day}'**
  String journeyPhotoDay(int day);

  /// No description provided for @journeyPhotoBefore.
  ///
  /// In en, this message translates to:
  /// **'Before'**
  String get journeyPhotoBefore;

  /// No description provided for @journeyPhotoCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get journeyPhotoCurrent;

  /// No description provided for @journeyPhotoBeforeSemantics.
  ///
  /// In en, this message translates to:
  /// **'Before photo, {day}'**
  String journeyPhotoBeforeSemantics(String day);

  /// No description provided for @journeyPhotoCurrentSemantics.
  ///
  /// In en, this message translates to:
  /// **'Current photo, {day}'**
  String journeyPhotoCurrentSemantics(String day);

  /// No description provided for @journeyPhotoCaptureSemantics.
  ///
  /// In en, this message translates to:
  /// **'Take today\'s progress photo'**
  String get journeyPhotoCaptureSemantics;

  /// No description provided for @journeyPhotosEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your photos will appear here as the cycle unfolds.'**
  String get journeyPhotosEmpty;

  /// No description provided for @journeyPhotoGallerySemantics.
  ///
  /// In en, this message translates to:
  /// **'Progress photo, {day}'**
  String journeyPhotoGallerySemantics(String day);

  /// No description provided for @journeyContinuesTitle.
  ///
  /// In en, this message translates to:
  /// **'YOUR JOURNEY CONTINUES'**
  String get journeyContinuesTitle;

  /// No description provided for @journeyContinuesSemantics.
  ///
  /// In en, this message translates to:
  /// **'Your journey continues, {title}'**
  String journeyContinuesSemantics(String title);

  /// No description provided for @journeyContinuesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Frequency · Cymatic Signature · Daily Ritual'**
  String get journeyContinuesSubtitle;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'SANCTUARY PROFILE'**
  String get profileTitle;

  /// No description provided for @profileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Personal details, daily ritual reminders & progress privacy'**
  String get profileSubtitle;

  /// No description provided for @profileMemberSemantics.
  ///
  /// In en, this message translates to:
  /// **'{name}, sanctuary member, day {day} of {total}'**
  String profileMemberSemantics(String name, int day, int total);

  /// No description provided for @profileMemberLabel.
  ///
  /// In en, this message translates to:
  /// **'SANCTUARY MEMBER — DAY {day} OF {total}'**
  String profileMemberLabel(int day, int total);

  /// No description provided for @profileAccountEdit.
  ///
  /// In en, this message translates to:
  /// **'EDIT'**
  String get profileAccountEdit;

  /// No description provided for @profileAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'YOUR DETAILS'**
  String get profileAccountTitle;

  /// No description provided for @profileAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Photo and name for your sanctuary.'**
  String get profileAccountSubtitle;

  /// No description provided for @profileAccountName.
  ///
  /// In en, this message translates to:
  /// **'NAME'**
  String get profileAccountName;

  /// No description provided for @profileAccountNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get profileAccountNameHint;

  /// No description provided for @profileAccountSave.
  ///
  /// In en, this message translates to:
  /// **'SAVE'**
  String get profileAccountSave;

  /// No description provided for @profileAccountClose.
  ///
  /// In en, this message translates to:
  /// **'CLOSE'**
  String get profileAccountClose;

  /// No description provided for @profileAccountPhotoSemantics.
  ///
  /// In en, this message translates to:
  /// **'Your profile photo'**
  String get profileAccountPhotoSemantics;

  /// No description provided for @profileRecommendationTitle.
  ///
  /// In en, this message translates to:
  /// **'YOUR HIKARU RECOMMENDATION'**
  String get profileRecommendationTitle;

  /// No description provided for @profileRecommendationFacialRitual.
  ///
  /// In en, this message translates to:
  /// **'Facial ritual'**
  String get profileRecommendationFacialRitual;

  /// No description provided for @profileRemindersTitle.
  ///
  /// In en, this message translates to:
  /// **'RITUAL ALARMS & REMINDERS'**
  String get profileRemindersTitle;

  /// No description provided for @profileReminderMorningTitle.
  ///
  /// In en, this message translates to:
  /// **'Morning Sacred Ritual'**
  String get profileReminderMorningTitle;

  /// No description provided for @profileReminderMorningDetail.
  ///
  /// In en, this message translates to:
  /// **'Meditation & facial massage'**
  String get profileReminderMorningDetail;

  /// No description provided for @profileReminderEveningTitle.
  ///
  /// In en, this message translates to:
  /// **'Evening Reflection & Breath'**
  String get profileReminderEveningTitle;

  /// No description provided for @profileReminderEveningDetail.
  ///
  /// In en, this message translates to:
  /// **'Conscious breathing before sleep'**
  String get profileReminderEveningDetail;

  /// No description provided for @notificationMorningTitle.
  ///
  /// In en, this message translates to:
  /// **'Your morning ritual awaits'**
  String get notificationMorningTitle;

  /// No description provided for @notificationMorningBody.
  ///
  /// In en, this message translates to:
  /// **'Merkaba, facial and body ritual, and your crystal. A few minutes just for you.'**
  String get notificationMorningBody;

  /// No description provided for @notificationEveningTitle.
  ///
  /// In en, this message translates to:
  /// **'Evening reflection'**
  String get notificationEveningTitle;

  /// No description provided for @notificationEveningBody.
  ///
  /// In en, this message translates to:
  /// **'Breathe slowly and close your day with calm.'**
  String get notificationEveningBody;

  /// No description provided for @profileReminderTimeSemantics.
  ///
  /// In en, this message translates to:
  /// **'{title} time, {time}. Double tap to change'**
  String profileReminderTimeSemantics(String title, String time);

  /// No description provided for @profileDefaultAvatarSemantics.
  ///
  /// In en, this message translates to:
  /// **'Profile photo not set'**
  String get profileDefaultAvatarSemantics;

  /// No description provided for @profileReminderSemantics.
  ///
  /// In en, this message translates to:
  /// **'{title} reminder'**
  String profileReminderSemantics(String title);

  /// No description provided for @profilePrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'YOUR DATA, TREATED WITH REVERENCE'**
  String get profilePrivacyTitle;

  /// No description provided for @profilePrivacyBody.
  ///
  /// In en, this message translates to:
  /// **'Your facial photos and personal information stay with your account. Open Privacy to review what is kept.'**
  String get profilePrivacyBody;

  /// No description provided for @profilePrivacyOpenSemantics.
  ///
  /// In en, this message translates to:
  /// **'Open privacy settings'**
  String get profilePrivacyOpenSemantics;

  /// No description provided for @profilePrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get profilePrivacy;

  /// No description provided for @privacyScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'PRIVACY'**
  String get privacyScreenTitle;

  /// No description provided for @privacyScreenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What Hikaru keeps, and why.'**
  String get privacyScreenSubtitle;

  /// No description provided for @privacyPhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Your face photo'**
  String get privacyPhotoTitle;

  /// No description provided for @privacyPhotoBody.
  ///
  /// In en, this message translates to:
  /// **'Used to personalize your facial ritual and your profile picture. You can replace it any time from your details.'**
  String get privacyPhotoBody;

  /// No description provided for @privacyProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Your name and profile'**
  String get privacyProfileTitle;

  /// No description provided for @privacyProfileBody.
  ///
  /// In en, this message translates to:
  /// **'Shown only inside your sanctuary to greet you.'**
  String get privacyProfileBody;

  /// No description provided for @privacyJourneyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your journey'**
  String get privacyJourneyTitle;

  /// No description provided for @privacyJourneyBody.
  ///
  /// In en, this message translates to:
  /// **'Your crystal, protocol and daily progress, so your 30-day cycle is here when you return.'**
  String get privacyJourneyBody;

  /// No description provided for @privacyRemindersTitle.
  ///
  /// In en, this message translates to:
  /// **'Your reminders'**
  String get privacyRemindersTitle;

  /// No description provided for @privacyRemindersBody.
  ///
  /// In en, this message translates to:
  /// **'Reminder times are used only to notify you of your rituals.'**
  String get privacyRemindersBody;

  /// No description provided for @profileCycleTitle.
  ///
  /// In en, this message translates to:
  /// **'30-DAY CYCLE'**
  String get profileCycleTitle;

  /// No description provided for @profileCycleInProgress.
  ///
  /// In en, this message translates to:
  /// **'Your journey is in progress'**
  String get profileCycleInProgress;

  /// No description provided for @profileCycleComplete.
  ///
  /// In en, this message translates to:
  /// **'Complete your cycle'**
  String get profileCycleComplete;

  /// No description provided for @profileCycleUnlock.
  ///
  /// In en, this message translates to:
  /// **'At day {total}, you’ll unlock your new diagnosis and recalibrate your crystal, frequency and cymatic signature.'**
  String profileCycleUnlock(int total);

  /// No description provided for @profileCycleEnd.
  ///
  /// In en, this message translates to:
  /// **'END CYCLE'**
  String get profileCycleEnd;

  /// No description provided for @profileSignOut.
  ///
  /// In en, this message translates to:
  /// **'SIGN OUT'**
  String get profileSignOut;

  /// No description provided for @profileSignOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get profileSignOutTitle;

  /// No description provided for @profileSignOutBody.
  ///
  /// In en, this message translates to:
  /// **'Your progress is saved to your account and will be here when you sign in again.'**
  String get profileSignOutBody;

  /// No description provided for @profileSignOutCancel.
  ///
  /// In en, this message translates to:
  /// **'STAY'**
  String get profileSignOutCancel;

  /// No description provided for @profileSignOutConfirm.
  ///
  /// In en, this message translates to:
  /// **'SIGN OUT'**
  String get profileSignOutConfirm;

  /// No description provided for @profileSignOutError.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t sign you out. Check your connection and try again.'**
  String get profileSignOutError;

  /// No description provided for @libraryTitle.
  ///
  /// In en, this message translates to:
  /// **'LIBRARY'**
  String get libraryTitle;

  /// No description provided for @librarySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sacred knowledge for your journey'**
  String get librarySubtitle;

  /// No description provided for @libraryBackSemantics.
  ///
  /// In en, this message translates to:
  /// **'Back to library'**
  String get libraryBackSemantics;

  /// No description provided for @libraryChapterCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 chapter} other{{count} chapters}}'**
  String libraryChapterCount(int count);

  /// No description provided for @libraryReadingTime.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min read'**
  String libraryReadingTime(int minutes);

  /// No description provided for @libraryFilterAll.
  ///
  /// In en, this message translates to:
  /// **'ALL'**
  String get libraryFilterAll;

  /// No description provided for @libraryFilterAllSemantics.
  ///
  /// In en, this message translates to:
  /// **'Show all chapters'**
  String get libraryFilterAllSemantics;

  /// No description provided for @libraryFilterChapterSemantics.
  ///
  /// In en, this message translates to:
  /// **'Go to chapter {number}, {heading}'**
  String libraryFilterChapterSemantics(int number, String heading);

  /// No description provided for @libraryChapterLabel.
  ///
  /// In en, this message translates to:
  /// **'CHAPTER {number}'**
  String libraryChapterLabel(String number);

  /// No description provided for @libraryOpenChapterSemantics.
  ///
  /// In en, this message translates to:
  /// **'Open chapter {number}, {heading}'**
  String libraryOpenChapterSemantics(int number, String heading);

  /// No description provided for @libraryNextLabel.
  ///
  /// In en, this message translates to:
  /// **'NEXT IN LIBRARY'**
  String get libraryNextLabel;

  /// No description provided for @libraryNextSemantics.
  ///
  /// In en, this message translates to:
  /// **'Next in library, {label}'**
  String libraryNextSemantics(String label);

  /// No description provided for @libraryRead.
  ///
  /// In en, this message translates to:
  /// **'READ'**
  String get libraryRead;

  /// No description provided for @libraryReadMore.
  ///
  /// In en, this message translates to:
  /// **'READ MORE'**
  String get libraryReadMore;

  /// No description provided for @libraryReadLess.
  ///
  /// In en, this message translates to:
  /// **'READ LESS'**
  String get libraryReadLess;

  /// No description provided for @libraryTextCollectionName.
  ///
  /// In en, this message translates to:
  /// **'{id, select, merkaba{MERKABA} rituals{HIKARU RITUALS} other{}}'**
  String libraryTextCollectionName(String id);

  /// No description provided for @libraryTextCollectionDetail.
  ///
  /// In en, this message translates to:
  /// **'{id, select, merkaba{Geometry & Energy} rituals{Face & Body} jade{Balance\n& Harmony} whiteQuartz{Clarity\n& Renewal} redJasper{Vitality\n& Grounding} obsidian{Protection\n& Transformation} other{}}'**
  String libraryTextCollectionDetail(String id);

  /// No description provided for @libraryTextCollectionCategory.
  ///
  /// In en, this message translates to:
  /// **'{id, select, merkaba{SACRED GEOMETRY} rituals{RITUAL GUIDE} other{CRYSTAL GUIDE}}'**
  String libraryTextCollectionCategory(String id);

  /// No description provided for @libraryCrystalHeadingTemple.
  ///
  /// In en, this message translates to:
  /// **'Temple'**
  String get libraryCrystalHeadingTemple;

  /// No description provided for @libraryCrystalHeadingPurpose.
  ///
  /// In en, this message translates to:
  /// **'Purpose'**
  String get libraryCrystalHeadingPurpose;

  /// No description provided for @libraryCrystalHeadingSkin.
  ///
  /// In en, this message translates to:
  /// **'Skin'**
  String get libraryCrystalHeadingSkin;

  /// No description provided for @libraryCrystalHeadingMeridians.
  ///
  /// In en, this message translates to:
  /// **'Meridians'**
  String get libraryCrystalHeadingMeridians;

  /// No description provided for @libraryCrystalHeadingFrequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get libraryCrystalHeadingFrequency;

  /// No description provided for @libraryCrystalHeadingEnvironment.
  ///
  /// In en, this message translates to:
  /// **'Environment'**
  String get libraryCrystalHeadingEnvironment;

  /// No description provided for @libraryCrystalHeadingIntention.
  ///
  /// In en, this message translates to:
  /// **'Intention'**
  String get libraryCrystalHeadingIntention;

  /// No description provided for @libraryCrystalIntention.
  ///
  /// In en, this message translates to:
  /// **'{crystal, select, whiteQuartz{Clarity, Expansion, Radiance} jade{Harmony, Self-Love, Renewal} obsidian{Protection, Renewal, Transformation} redJasper{Vitality, Grounding} other{}}'**
  String libraryCrystalIntention(String crystal);

  /// No description provided for @libraryMerkabaHeadingDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get libraryMerkabaHeadingDuration;

  /// No description provided for @libraryMerkabaHeadingBreath.
  ///
  /// In en, this message translates to:
  /// **'Breath'**
  String get libraryMerkabaHeadingBreath;

  /// No description provided for @libraryMerkabaHeadingScenes.
  ///
  /// In en, this message translates to:
  /// **'Scenes'**
  String get libraryMerkabaHeadingScenes;

  /// No description provided for @libraryMerkabaHeadingCues.
  ///
  /// In en, this message translates to:
  /// **'Cues'**
  String get libraryMerkabaHeadingCues;

  /// No description provided for @libraryMerkabaBreath.
  ///
  /// In en, this message translates to:
  /// **'Inhale 4 seconds. Hold 4 seconds. Exhale 6 seconds.\nEvery inhale creates. Every hold is organized. Every exhale reveals.\nBreath is the invisible architect. Air is the medium. Light is the material. Geometry is the result.'**
  String get libraryMerkabaBreath;

  /// No description provided for @libraryMerkabaScene1.
  ///
  /// In en, this message translates to:
  /// **'0:00–0:40 Human Blueprint. A figure of light with a pulsing heart traces the five-pointed star. Gyan Mudra. Presence and awareness.'**
  String get libraryMerkabaScene1;

  /// No description provided for @libraryMerkabaScene2.
  ///
  /// In en, this message translates to:
  /// **'0:40–1:30 Air Becomes the Vehicle. The star dissolves into ribbons of air that spiral with the breath. Vayu Mudra. Air, movement, and breath.'**
  String get libraryMerkabaScene2;

  /// No description provided for @libraryMerkabaScene3.
  ///
  /// In en, this message translates to:
  /// **'1:30–3:40 Breath Builds the Merkaba. The two interlocking tetrahedra are drawn edge by edge around the body. Lotus Mudra. Receiving and expansion.'**
  String get libraryMerkabaScene3;

  /// No description provided for @libraryMerkabaScene4.
  ///
  /// In en, this message translates to:
  /// **'3:40–4:30 Expansion Through Coherence. The triangles counter-rotate and the field expands with heart coherence. Akash Mudra. Spaciousness and consciousness.'**
  String get libraryMerkabaScene4;

  /// No description provided for @libraryMerkabaScene5.
  ///
  /// In en, this message translates to:
  /// **'4:30–5:00 The Heart Blossoms. The Merkaba slows, its lines soften and bloom into the Anahata heart mandala. Anjali. Integration and gratitude.'**
  String get libraryMerkabaScene5;

  /// No description provided for @libraryMerkabaCues.
  ///
  /// In en, this message translates to:
  /// **'A soft breath and a golden circle of light cue Inhale (4 seconds). The light rests and shimmers on Hold (4 seconds). The circle gently shrinks on Exhale (6 seconds).'**
  String get libraryMerkabaCues;

  /// No description provided for @libraryRitualsHeadingSequence.
  ///
  /// In en, this message translates to:
  /// **'Sequence'**
  String get libraryRitualsHeadingSequence;

  /// No description provided for @libraryRitualsSequence.
  ///
  /// In en, this message translates to:
  /// **'01 The Merkaba Room. Breathing 4·4·6: inhale 4 seconds, hold 4 seconds, exhale 6 seconds. Mudras.\n02 Hikaru Massage Experience. Facial Gua Sha. The massage maps meridians, lymphatic drainage, fascia, and the 54 facial muscles.\n03 Hikaru Massage Experience. Body Gua Sha. Timer. Pressure: Light, Moderate, Firm.\n04 Frequency and cymatics. 528 Hz, Maestro Jorge Alfano. Locked until the Merkaba meditation and the Gua Sha massage are complete.'**
  String get libraryRitualsSequence;

  /// Short tab label of each page of The Hikaru Ritual, by library topic id.
  ///
  /// In en, this message translates to:
  /// **'{id, select, rituals{THE RITUAL} gua_sha{GUA SHA} meridians{MERIDIANS} lymphatic{LYMPHATIC} fascia{FASCIA} other{}}'**
  String libraryTextRitualTab(String id);

  /// No description provided for @merkabaPlay.
  ///
  /// In en, this message translates to:
  /// **'PLAY'**
  String get merkabaPlay;

  /// No description provided for @merkabaPause.
  ///
  /// In en, this message translates to:
  /// **'PAUSE'**
  String get merkabaPause;

  /// No description provided for @merkabaRepeat.
  ///
  /// In en, this message translates to:
  /// **'REPEAT'**
  String get merkabaRepeat;

  /// No description provided for @merkabaSceneOf.
  ///
  /// In en, this message translates to:
  /// **'SCENE {number} OF {total}'**
  String merkabaSceneOf(int number, int total);

  /// No description provided for @merkabaBreaths.
  ///
  /// In en, this message translates to:
  /// **'BREATHS'**
  String get merkabaBreaths;

  /// No description provided for @merkabaRemaining.
  ///
  /// In en, this message translates to:
  /// **'REMAINING'**
  String get merkabaRemaining;

  /// No description provided for @merkabaCycle.
  ///
  /// In en, this message translates to:
  /// **'Cycle {percent}%'**
  String merkabaCycle(int percent);

  /// No description provided for @merkabaBreathsSemantics.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} breaths. Cycle {percent} percent'**
  String merkabaBreathsSemantics(int done, int total, int percent);

  /// No description provided for @merkabaSessionProgress.
  ///
  /// In en, this message translates to:
  /// **'Session progress'**
  String get merkabaSessionProgress;

  /// No description provided for @merkabaPercentValue.
  ///
  /// In en, this message translates to:
  /// **'{percent} percent'**
  String merkabaPercentValue(int percent);

  /// No description provided for @merkabaSilence.
  ///
  /// In en, this message translates to:
  /// **'Silence.'**
  String get merkabaSilence;

  /// No description provided for @merkabaWomanSemantics.
  ///
  /// In en, this message translates to:
  /// **'Seated woman in meditation'**
  String get merkabaWomanSemantics;

  /// No description provided for @merkabaTimeRemaining.
  ///
  /// In en, this message translates to:
  /// **'{time} remaining'**
  String merkabaTimeRemaining(String time);

  /// No description provided for @merkabaSessionLength.
  ///
  /// In en, this message translates to:
  /// **'TIME IN THE ROOM'**
  String get merkabaSessionLength;

  /// No description provided for @merkabaPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing the room'**
  String get merkabaPreparing;

  /// No description provided for @merkabaSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving today\'s progress'**
  String get merkabaSaving;

  /// No description provided for @merkabaSaved.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Merkaba is saved'**
  String get merkabaSaved;

  /// No description provided for @merkabaSavedOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Saved on this device'**
  String get merkabaSavedOnDevice;

  /// No description provided for @merkabaCycleDay.
  ///
  /// In en, this message translates to:
  /// **'Day {day} of {total}'**
  String merkabaCycleDay(int day, int total);

  /// No description provided for @merkabaDaysPracticed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day of Merkaba} other{{count} days of Merkaba}}'**
  String merkabaDaysPracticed(int count);

  /// No description provided for @merkabaPhaseInhale.
  ///
  /// In en, this message translates to:
  /// **'Inhale'**
  String get merkabaPhaseInhale;

  /// No description provided for @merkabaPhaseHold.
  ///
  /// In en, this message translates to:
  /// **'Hold'**
  String get merkabaPhaseHold;

  /// No description provided for @merkabaPhaseExhale.
  ///
  /// In en, this message translates to:
  /// **'Exhale'**
  String get merkabaPhaseExhale;

  /// No description provided for @merkabaScene1Title.
  ///
  /// In en, this message translates to:
  /// **'Human Blueprint'**
  String get merkabaScene1Title;

  /// No description provided for @merkabaScene1Purpose.
  ///
  /// In en, this message translates to:
  /// **'Presence and awareness'**
  String get merkabaScene1Purpose;

  /// No description provided for @merkabaScene2Title.
  ///
  /// In en, this message translates to:
  /// **'Air Becomes the Vehicle'**
  String get merkabaScene2Title;

  /// No description provided for @merkabaScene2Purpose.
  ///
  /// In en, this message translates to:
  /// **'Air, movement, and breath'**
  String get merkabaScene2Purpose;

  /// No description provided for @merkabaScene3Title.
  ///
  /// In en, this message translates to:
  /// **'Breath Builds the Merkaba'**
  String get merkabaScene3Title;

  /// No description provided for @merkabaScene3Purpose.
  ///
  /// In en, this message translates to:
  /// **'Receiving and expansion'**
  String get merkabaScene3Purpose;

  /// No description provided for @merkabaScene4Title.
  ///
  /// In en, this message translates to:
  /// **'Expansion Through Coherence'**
  String get merkabaScene4Title;

  /// No description provided for @merkabaScene4Purpose.
  ///
  /// In en, this message translates to:
  /// **'Spaciousness and consciousness'**
  String get merkabaScene4Purpose;

  /// No description provided for @merkabaScene5Title.
  ///
  /// In en, this message translates to:
  /// **'The Heart Blossoms'**
  String get merkabaScene5Title;

  /// No description provided for @merkabaScene5Purpose.
  ///
  /// In en, this message translates to:
  /// **'Integration and gratitude'**
  String get merkabaScene5Purpose;

  /// Mudra shown from 0:00 to 0:40. Same name as in libraryMerkabaScene1.
  ///
  /// In en, this message translates to:
  /// **'Gyan Mudra'**
  String get merkabaMudra1Name;

  /// Mudra shown from 0:40 to 1:30. Same name as in libraryMerkabaScene2.
  ///
  /// In en, this message translates to:
  /// **'Vayu Mudra'**
  String get merkabaMudra2Name;

  /// Mudra shown from 1:30 to 3:40. Same name as in libraryMerkabaScene3.
  ///
  /// In en, this message translates to:
  /// **'Lotus Mudra'**
  String get merkabaMudra3Name;

  /// Mudra shown from 3:40 to 4:30. Same name as in libraryMerkabaScene4.
  ///
  /// In en, this message translates to:
  /// **'Akash Mudra'**
  String get merkabaMudra4Name;

  /// Mudra shown from 4:30 to 5:00. Same name as in libraryMerkabaScene5.
  ///
  /// In en, this message translates to:
  /// **'Anjali'**
  String get merkabaMudra5Name;

  /// No description provided for @massageTutorialTemple.
  ///
  /// In en, this message translates to:
  /// **'THE CRYSTAL TUTORIAL'**
  String get massageTutorialTemple;

  /// No description provided for @massageTutorialSubtitle.
  ///
  /// In en, this message translates to:
  /// **'HIKARU LIFT RITUAL · TUTORIAL'**
  String get massageTutorialSubtitle;

  /// No description provided for @massageZoneTutorial.
  ///
  /// In en, this message translates to:
  /// **'Tutorial'**
  String get massageZoneTutorial;

  /// No description provided for @massageInstructionTutorial.
  ///
  /// In en, this message translates to:
  /// **'Watch how to glide the crystal before you begin your frequency.'**
  String get massageInstructionTutorial;

  /// No description provided for @massageFaceTemple.
  ///
  /// In en, this message translates to:
  /// **'THE FACE TEMPLE'**
  String get massageFaceTemple;

  /// No description provided for @massageBodyTemple.
  ///
  /// In en, this message translates to:
  /// **'THE BODY TEMPLE'**
  String get massageBodyTemple;

  /// No description provided for @massageFaceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'HIKARU LIFT RITUAL · FACE'**
  String get massageFaceSubtitle;

  /// No description provided for @massageBodySubtitle.
  ///
  /// In en, this message translates to:
  /// **'HIKARU LIFT RITUAL · BODY'**
  String get massageBodySubtitle;

  /// No description provided for @massageVideoPlaySemantics.
  ///
  /// In en, this message translates to:
  /// **'Play ritual video'**
  String get massageVideoPlaySemantics;

  /// No description provided for @massageVideoPauseSemantics.
  ///
  /// In en, this message translates to:
  /// **'Pause ritual video'**
  String get massageVideoPauseSemantics;

  /// No description provided for @massageBackSemantics.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get massageBackSemantics;

  /// No description provided for @massageSound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get massageSound;

  /// No description provided for @massageMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get massageMoreOptions;

  /// No description provided for @massageRitualSheet.
  ///
  /// In en, this message translates to:
  /// **'Ritual sheet'**
  String get massageRitualSheet;

  /// No description provided for @massageBreathe.
  ///
  /// In en, this message translates to:
  /// **'BREATHE'**
  String get massageBreathe;

  /// No description provided for @massageDuration.
  ///
  /// In en, this message translates to:
  /// **'DURATION'**
  String get massageDuration;

  /// No description provided for @massageInhale.
  ///
  /// In en, this message translates to:
  /// **'INHALE'**
  String get massageInhale;

  /// No description provided for @massageExhale.
  ///
  /// In en, this message translates to:
  /// **'EXHALE'**
  String get massageExhale;

  /// No description provided for @massagePreviousZone.
  ///
  /// In en, this message translates to:
  /// **'Previous zone'**
  String get massagePreviousZone;

  /// No description provided for @massageNextZone.
  ///
  /// In en, this message translates to:
  /// **'Next zone'**
  String get massageNextZone;

  /// No description provided for @massageRestart.
  ///
  /// In en, this message translates to:
  /// **'RESTART'**
  String get massageRestart;

  /// No description provided for @massageRestartSemantics.
  ///
  /// In en, this message translates to:
  /// **'Restart ritual'**
  String get massageRestartSemantics;

  /// No description provided for @massageSessionLength.
  ///
  /// In en, this message translates to:
  /// **'SESSION LENGTH'**
  String get massageSessionLength;

  /// No description provided for @massageMinutesChip.
  ///
  /// In en, this message translates to:
  /// **'{minutes} MIN'**
  String massageMinutesChip(int minutes);

  /// No description provided for @ritualVideoPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'RITUAL VIDEO'**
  String get ritualVideoPlaceholder;

  /// No description provided for @ritualVideoSemantics.
  ///
  /// In en, this message translates to:
  /// **'Ritual video'**
  String get ritualVideoSemantics;

  /// No description provided for @massageZoneJawline.
  ///
  /// In en, this message translates to:
  /// **'Jawline'**
  String get massageZoneJawline;

  /// No description provided for @massageZoneNeck.
  ///
  /// In en, this message translates to:
  /// **'Neck'**
  String get massageZoneNeck;

  /// No description provided for @massageZoneCheeks.
  ///
  /// In en, this message translates to:
  /// **'Cheeks'**
  String get massageZoneCheeks;

  /// No description provided for @massageZoneNasolabial.
  ///
  /// In en, this message translates to:
  /// **'Nasolabial'**
  String get massageZoneNasolabial;

  /// No description provided for @massageZoneForehead.
  ///
  /// In en, this message translates to:
  /// **'Forehead'**
  String get massageZoneForehead;

  /// No description provided for @massageZoneBody.
  ///
  /// In en, this message translates to:
  /// **'Body'**
  String get massageZoneBody;

  /// No description provided for @massageZoneLegs.
  ///
  /// In en, this message translates to:
  /// **'Legs'**
  String get massageZoneLegs;

  /// No description provided for @massageZoneAbdomen.
  ///
  /// In en, this message translates to:
  /// **'Abdomen'**
  String get massageZoneAbdomen;

  /// No description provided for @massageZoneChest.
  ///
  /// In en, this message translates to:
  /// **'Chest'**
  String get massageZoneChest;

  /// No description provided for @massageInstructionJawline.
  ///
  /// In en, this message translates to:
  /// **'Place Hikaru beneath the ear, then glide upward along the jawline.'**
  String get massageInstructionJawline;

  /// No description provided for @massageInstructionNeck.
  ///
  /// In en, this message translates to:
  /// **'Glide Hikaru down the sides of the neck, from the jaw to the collarbone.'**
  String get massageInstructionNeck;

  /// No description provided for @massageInstructionCheeks.
  ///
  /// In en, this message translates to:
  /// **'Sweep Hikaru from the side of the nose outward across the cheekbones.'**
  String get massageInstructionCheeks;

  /// No description provided for @massageInstructionNasolabial.
  ///
  /// In en, this message translates to:
  /// **'Glide Hikaru from the corner of the mouth up toward the temple.'**
  String get massageInstructionNasolabial;

  /// No description provided for @massageInstructionForehead.
  ///
  /// In en, this message translates to:
  /// **'Glide Hikaru from the brows upward to the hairline, then out to the temples.'**
  String get massageInstructionForehead;

  /// No description provided for @massageInstructionBody.
  ///
  /// In en, this message translates to:
  /// **'Sweep Hikaru upward along the arms and hips, one side at a time.'**
  String get massageInstructionBody;

  /// No description provided for @massageInstructionLegs.
  ///
  /// In en, this message translates to:
  /// **'Glide Hikaru upward from the ankles toward the knees and thighs.'**
  String get massageInstructionLegs;

  /// No description provided for @massageInstructionAbdomen.
  ///
  /// In en, this message translates to:
  /// **'Trace slow clockwise circles around the navel.'**
  String get massageInstructionAbdomen;

  /// No description provided for @massageInstructionChest.
  ///
  /// In en, this message translates to:
  /// **'Glide Hikaru from the sternum outward toward the underarms.'**
  String get massageInstructionChest;

  /// No description provided for @authFaceIdSemantics.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Face ID'**
  String get authFaceIdSemantics;

  /// No description provided for @biometricFaceId.
  ///
  /// In en, this message translates to:
  /// **'Face ID'**
  String get biometricFaceId;

  /// No description provided for @biometricTouchId.
  ///
  /// In en, this message translates to:
  /// **'Touch ID'**
  String get biometricTouchId;

  /// No description provided for @biometricFingerprint.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint'**
  String get biometricFingerprint;

  /// No description provided for @biometricOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable {method}'**
  String biometricOfferTitle(String method);

  /// No description provided for @biometricOfferBody.
  ///
  /// In en, this message translates to:
  /// **'Open Hikaru next time with {method}. Your password stays on this phone.'**
  String biometricOfferBody(String method);

  /// No description provided for @biometricOfferAccept.
  ///
  /// In en, this message translates to:
  /// **'Enable {method}'**
  String biometricOfferAccept(String method);

  /// No description provided for @biometricOfferDecline.
  ///
  /// In en, this message translates to:
  /// **'NOT NOW'**
  String get biometricOfferDecline;

  /// No description provided for @biometricSignInReason.
  ///
  /// In en, this message translates to:
  /// **'Confirm to sign in to Hikaru'**
  String get biometricSignInReason;

  /// No description provided for @biometricEnableReason.
  ///
  /// In en, this message translates to:
  /// **'Confirm to turn on {method}'**
  String biometricEnableReason(String method);

  /// Title of the language preference card on the profile screen.
  ///
  /// In en, this message translates to:
  /// **'LANGUAGE'**
  String get profileLanguageCardTitle;

  /// Helper text under the language preference card title.
  ///
  /// In en, this message translates to:
  /// **'Choose the language for the app.'**
  String get profileLanguageCardSubtitle;

  /// Tooltip and accessibility label of the globe button that opens the language menu.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get languageMenuTooltip;

  /// Accessibility label announcing the headphones note dialog.
  ///
  /// In en, this message translates to:
  /// **'Headphones recommended'**
  String get headphonesDialogSemanticsLabel;

  /// Small gold overline at the top of the headphones dialog, shown before the cymatic starts.
  ///
  /// In en, this message translates to:
  /// **'AWAKEN YOUR SENSES'**
  String get headphonesDialogEyebrow;

  /// Single line of copy in the headphones dialog inviting the user to wear headphones.
  ///
  /// In en, this message translates to:
  /// **'Put on your headphones and let the frequency surround you.'**
  String get headphonesDialogBody;

  /// Primary button of the headphones dialog: starts the frequency and the cymatic.
  ///
  /// In en, this message translates to:
  /// **'ACTIVATE MY FREQUENCY'**
  String get headphonesDialogReady;

  /// Secondary button of the headphones dialog: continue without headphones.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE WITHOUT HEADPHONES'**
  String get headphonesDialogContinueWithout;

  /// Primary button on the crystal screen that opens the vertical tutorial video.
  ///
  /// In en, this message translates to:
  /// **'VIDEO TUTORIAL'**
  String get crystalTutorialButton;

  /// Primary button on the crystal screen that starts the frequency and cymatic flow.
  ///
  /// In en, this message translates to:
  /// **'START YOUR FREQUENCY'**
  String get crystalStartFrequencyButton;

  /// Secondary button on the crystal screen that opens this crystal's page in the Library.
  ///
  /// In en, this message translates to:
  /// **'YOUR CRYSTAL'**
  String get crystalYourCrystalLibraryButton;

  /// Subtle note on the tutorial placeholder shown while the crystal's video has not been delivered.
  ///
  /// In en, this message translates to:
  /// **'Tutorial video coming soon'**
  String get crystalTutorialPendingNote;

  /// Message shown after a tutorial video ends, before moving on to the frequency.
  ///
  /// In en, this message translates to:
  /// **'Your crystal ritual is ready. Now enter the frequency.'**
  String get crystalTutorialReadyTitle;

  /// Button that skips the rest of the tutorial and goes on to the headphones step and the cymatic.
  ///
  /// In en, this message translates to:
  /// **'CONTINUE TO RESONANCE'**
  String get crystalContinueToResonance;

  /// Body of the reminder dialog shown when the user starts the frequency without having watched the tutorial.
  ///
  /// In en, this message translates to:
  /// **'Have you watched the video tutorial? It shows how to use your roller during the resonance.'**
  String get crystalTutorialReminderBody;

  /// Primary button of the tutorial reminder dialog: opens the tutorial.
  ///
  /// In en, this message translates to:
  /// **'WATCH TUTORIAL'**
  String get crystalWatchTutorial;

  /// Accessibility label of the pause button in the tutorial video controls.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get tutorialPause;

  /// Accessibility label of the resume button in the tutorial video controls.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get tutorialResume;

  /// Accessibility label of the replay button in the tutorial video controls.
  ///
  /// In en, this message translates to:
  /// **'Replay'**
  String get tutorialReplay;

  /// Accessibility label of the close button of the tutorial video.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get tutorialClose;

  /// No description provided for @cymaticRewind.
  ///
  /// In en, this message translates to:
  /// **'Back 10 seconds'**
  String get cymaticRewind;

  /// No description provided for @cymaticProgress.
  ///
  /// In en, this message translates to:
  /// **'Frequency progress'**
  String get cymaticProgress;

  /// No description provided for @cymaticProgressValue.
  ///
  /// In en, this message translates to:
  /// **'{elapsed} of {total}'**
  String cymaticProgressValue(String elapsed, String total);

  /// Accessibility label of the stop button shown over the cymatic projection when the screen is tapped.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get cymaticStop;

  /// Title of the closing screen after the cymatic ends.
  ///
  /// In en, this message translates to:
  /// **'RETURN TO COHERENCE'**
  String get resonanceReturnTitle;

  /// Subtitle of the closing screen after the cymatic ends.
  ///
  /// In en, this message translates to:
  /// **'Carry this moment of harmony with you'**
  String get resonanceReturnSubtitle;

  /// Primary button of the closing screen: returns to Home.
  ///
  /// In en, this message translates to:
  /// **'COMPLETE MY RITUAL'**
  String get resonanceCompleteRitual;

  /// No description provided for @resonanceExploreMeaning.
  ///
  /// In en, this message translates to:
  /// **'Explore the meaning of crystals'**
  String get resonanceExploreMeaning;

  /// No description provided for @templesChangeTitle.
  ///
  /// In en, this message translates to:
  /// **'Change your crystal?'**
  String get templesChangeTitle;

  /// No description provided for @templesChangeBody.
  ///
  /// In en, this message translates to:
  /// **'Your ritual will move from {from} to {to}.'**
  String templesChangeBody(String from, String to);

  /// No description provided for @templesChangeConfirm.
  ///
  /// In en, this message translates to:
  /// **'CHANGE CRYSTAL'**
  String get templesChangeConfirm;

  /// No description provided for @templesChangeCancel.
  ///
  /// In en, this message translates to:
  /// **'Keep {current}'**
  String templesChangeCancel(String current);

  /// Secondary button of the closing screen: opens the Four Temples map.
  ///
  /// In en, this message translates to:
  /// **'EXPLORE ANOTHER TEMPLE'**
  String get resonanceExploreAnotherTemple;

  /// Heading of the Library chapter, and label of the closing-screen link, explaining why this crystal was recommended to the user.
  ///
  /// In en, this message translates to:
  /// **'Why we recommended this crystal'**
  String get libraryCrystalHeadingWhyRecommended;

  /// Link on the closing screen, shown when the crystal is not the user's recommended one, that opens it in the Library.
  ///
  /// In en, this message translates to:
  /// **'Discover this crystal in the Library'**
  String get resonanceDiscoverInLibraryLink;

  /// Accessibility label for the track length shown next to the frequency, for example 4:32.
  ///
  /// In en, this message translates to:
  /// **'Track length {duration}'**
  String crystalTrackDurationSemantics(String duration);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
