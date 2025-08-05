import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_no.dart';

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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('no')
  ];

  /// Main heading on the login screen.
  ///
  /// In en, this message translates to:
  /// **'Login to Continue'**
  String get loginTitle;

  /// Subheading below the login title encouraging users to sign in.
  ///
  /// In en, this message translates to:
  /// **'Join 5M+ users trusting us.'**
  String get loginSubtitle;

  /// Button text for logging in using Google.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// Button text for logging in using Apple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get continueWithApple;

  /// Label for the voice screen in the bottom navigation bar.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get voiceLabel;

  /// Label for the camera screen in the bottom navigation bar.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get cameraLabel;

  /// Hint text shown in the input field for translation.
  ///
  /// In en, this message translates to:
  /// **'Write to translate'**
  String get writeToTranslate;

  /// Button to clear the input text.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// Button to translate the entered text.
  ///
  /// In en, this message translates to:
  /// **'Translate'**
  String get translate;

  /// Default placeholder when no speech is captured.
  ///
  /// In en, this message translates to:
  /// **'Tap Mic to talk'**
  String get tapMicToTalk;

  /// Title in the AppBar for selecting a language.
  ///
  /// In en, this message translates to:
  /// **'Choose Language'**
  String get chooseLanguageTitle;

  /// Hint text for the language search field.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchHint;

  /// Label for free language section.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get freeSectionTitle;

  /// Title of the settings screen.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Button label to prompt user to upgrade to Pro version.
  ///
  /// In en, this message translates to:
  /// **'Become Pro'**
  String get becomePro;

  /// Label for navigating to terms and conditions screen.
  ///
  /// In en, this message translates to:
  /// **'Terms & Condition'**
  String get termsAndConditions;

  /// Label for navigating to manage subscriptions.
  ///
  /// In en, this message translates to:
  /// **'Subscription Management'**
  String get subscriptionManagement;

  /// Label for navigating to support and frequently asked questions.
  ///
  /// In en, this message translates to:
  /// **'Support & FAQ’s'**
  String get supportAndFaq;

  /// Label for navigating to privacy policy screen.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// Label for logout button.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// App bar title for the subscription plan page.
  ///
  /// In en, this message translates to:
  /// **'Your Plan'**
  String get yourPlanTitle;

  /// Label showing the user's active premium subscription plan and its price.
  ///
  /// In en, this message translates to:
  /// **'Premium Plan - \$4.99/month'**
  String get premiumPlanLabel;

  /// Label indicating the subscription renewal date.
  ///
  /// In en, this message translates to:
  /// **'Renews: Jan 15, 2025'**
  String get renewsLabel;

  /// Button text to cancel the active subscription.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelLabel;

  /// Displayed partially hidden card number.
  ///
  /// In en, this message translates to:
  /// **'1234 **** **** **82'**
  String get maskedCardNumber;

  /// Button label to add a new payment method.
  ///
  /// In en, this message translates to:
  /// **'Add New Card'**
  String get addNewCardLabel;

  /// AppBar title for the FAQ support page.
  ///
  /// In en, this message translates to:
  /// **'Support/FAQ'**
  String get supportFaqTitle;

  /// First FAQ question displayed in both the box and list.
  ///
  /// In en, this message translates to:
  /// **'How does the translator app work?'**
  String get faq1Question;

  /// Answer to the first FAQ question.
  ///
  /// In en, this message translates to:
  /// **'The app uses advanced AI and machine\nlearning to translate text, speech, or\nimages in real time. You can type, speak,\nor scan text, and the app will convert it\ninto your desired language.'**
  String get faq1Answer;

  /// Second FAQ question.
  ///
  /// In en, this message translates to:
  /// **'Does the app work offline?'**
  String get faq2Question;

  /// Third FAQ question about real-time spoken translation.
  ///
  /// In en, this message translates to:
  /// **'Can I translate spoken conversations in\nreal time?'**
  String get faq3Question;

  /// Fourth FAQ question about data security.
  ///
  /// In en, this message translates to:
  /// **'Is my data secure when using the app?'**
  String get faq4Question;

  /// FAQ question about supported languages in the app.
  ///
  /// In en, this message translates to:
  /// **'Which languages are supported by the app?'**
  String get faqQ5;

  /// Text shown before displaying support email address.
  ///
  /// In en, this message translates to:
  /// **'For any query connect with us'**
  String get faqContactPrompt;

  /// Support contact email shown on FAQ page.
  ///
  /// In en, this message translates to:
  /// **'support@app.com'**
  String get faqSupportEmail;

  /// Title of the Privacy Policy screen.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicyTitle;

  /// Introduction text for the privacy policy.
  ///
  /// In en, this message translates to:
  /// **'Thank you for using [Your Translator App Name]. We respect your privacy and are committed to protecting your personal data. This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our app.'**
  String get privacyIntro;

  /// Title for the 'Information We Collect' section.
  ///
  /// In en, this message translates to:
  /// **'1. Information We Collect'**
  String get section1Title;

  /// Subsection title for personal data information.
  ///
  /// In en, this message translates to:
  /// **'a. Personal Data'**
  String get section1aTitle;

  /// First bullet point under personal data.
  ///
  /// In en, this message translates to:
  /// **'  If you create an account, we may collect'**
  String get section1aText1;

  /// Second line of the account creation data.
  ///
  /// In en, this message translates to:
  /// **'  your name, email address, and login'**
  String get section1aText2;

  /// Third line of the account creation data.
  ///
  /// In en, this message translates to:
  /// **'  credentials.'**
  String get section1aText3;

  /// Bullet point for support contact data.
  ///
  /// In en, this message translates to:
  /// **'  If you contact support, we may collect your'**
  String get section1aText4;

  /// Continuation of support contact data.
  ///
  /// In en, this message translates to:
  /// **'  email and any messages you send.'**
  String get section1aText5;

  /// Subtitle for translation data section.
  ///
  /// In en, this message translates to:
  /// **'b. Translation Data'**
  String get section1bTitle;

  /// Bullet point for text/speech input data collection.
  ///
  /// In en, this message translates to:
  /// **'  Text/Speech Input: When you enter text or'**
  String get section1bText1;

  /// Continuation of voice translation data.
  ///
  /// In en, this message translates to:
  /// **'  use voice translation, the content is'**
  String get section1bText2;

  /// Completion of voice translation bullet.
  ///
  /// In en, this message translates to:
  /// **'  processed to provide translations.'**
  String get section1bText3;

  /// Bullet point for image translation data.
  ///
  /// In en, this message translates to:
  /// **'  Camera/Image Data: If you use image'**
  String get section1bText4;

  /// Continuation of image translation data.
  ///
  /// In en, this message translates to:
  /// **'  translation, we process the text extracted'**
  String get section1bText5;

  /// Completion of image translation bullet.
  ///
  /// In en, this message translates to:
  /// **'  from images but do not store the images.'**
  String get section1bText6;

  /// Subtitle for usage and analytics section.
  ///
  /// In en, this message translates to:
  /// **'c. Usage & Analytics'**
  String get section1cTitle;

  /// Bullet point for app usage data collection.
  ///
  /// In en, this message translates to:
  /// **'  Data We collect app usage data (e.g features'**
  String get section1cText1;

  /// Continuation of app usage data.
  ///
  /// In en, this message translates to:
  /// **'   used, session duration) to improve'**
  String get section1cText2;

  /// Final part of app usage data bullet.
  ///
  /// In en, this message translates to:
  /// **'  performance.'**
  String get section1cText3;

  /// Bullet point for device info collection.
  ///
  /// In en, this message translates to:
  /// **'  Device information (e.g., OS version,'**
  String get section1cText4;

  /// Continuation of device info bullet.
  ///
  /// In en, this message translates to:
  /// **'  model) may be collected for'**
  String get section1cText5;

  /// Completion of device info bullet.
  ///
  /// In en, this message translates to:
  /// **'  troubleshooting.'**
  String get section1cText6;

  /// Subtitle for app permissions section.
  ///
  /// In en, this message translates to:
  /// **'d. Permissions'**
  String get section1dTitle;

  /// Bullet for microphone permission.
  ///
  /// In en, this message translates to:
  /// **'  Microphone: Required for voice translation'**
  String get section1dText1;

  /// Clarification for microphone permission.
  ///
  /// In en, this message translates to:
  /// **'  (processed in real-time).'**
  String get section1dText2;

  /// Bullet for camera permission.
  ///
  /// In en, this message translates to:
  /// **'  Camera: Used for scanning and translating'**
  String get section1dText3;

  /// Clarification for camera permission.
  ///
  /// In en, this message translates to:
  /// **'  text in images.'**
  String get section1dText4;

  /// Bullet for storage permission.
  ///
  /// In en, this message translates to:
  /// **'  Storage (Optional): If you save translations'**
  String get section1dText5;

  /// Clarification for storage permission.
  ///
  /// In en, this message translates to:
  /// **'  or download language packs'**
  String get section1dText6;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'no'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'no': return AppLocalizationsNo();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
