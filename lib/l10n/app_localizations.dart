import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';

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
    Locale('pt'),
  ];

  /// No description provided for @internalServerError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on our end. Please try again later or contact support if the issue persists.'**
  String get internalServerError;

  /// No description provided for @badRequestError.
  ///
  /// In en, this message translates to:
  /// **'The request was malformed or contains invalid data. Please check your input and try again.'**
  String get badRequestError;

  /// No description provided for @notFoundError.
  ///
  /// In en, this message translates to:
  /// **'The requested resource could not be found. It may have been deleted or never existed.'**
  String get notFoundError;

  /// No description provided for @noConnectionError.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Check your connection and try again.'**
  String get noConnectionError;

  /// No description provided for @invalidCredentialsError.
  ///
  /// In en, this message translates to:
  /// **'The email or password you entered is incorrect. Please double-check and try again.'**
  String get invalidCredentialsError;

  /// No description provided for @nameIsTooShortError.
  ///
  /// In en, this message translates to:
  /// **'The name you entered is too short. Please use at least the minimum number of characters required.'**
  String get nameIsTooShortError;

  /// No description provided for @nameIsTooLongError.
  ///
  /// In en, this message translates to:
  /// **'The name you entered exceeds the maximum allowed length. Please shorten it and try again.'**
  String get nameIsTooLongError;

  /// No description provided for @biographyIsTooLongError.
  ///
  /// In en, this message translates to:
  /// **'The biography you entered exceeds the maximum allowed length. Please shorten it and try again.'**
  String get biographyIsTooLongError;

  /// No description provided for @invalidEmailError.
  ///
  /// In en, this message translates to:
  /// **'The email address you entered is not valid. Please enter a correctly formatted email (e.g. user@example.com).'**
  String get invalidEmailError;

  /// No description provided for @weakPasswordError.
  ///
  /// In en, this message translates to:
  /// **'Your password must have 8 to 32 characters, including at least one number and one symbol (anything other than a letter, number or space, e.g. ! or _), and can\'t start or end with a space.'**
  String get weakPasswordError;

  /// No description provided for @userAlreadyExistsError.
  ///
  /// In en, this message translates to:
  /// **'An account with this email address already exists. Try logging in instead, or use a different email to register.'**
  String get userAlreadyExistsError;

  /// No description provided for @accountCreatedLoginRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Your account was created. Log in to continue.'**
  String get accountCreatedLoginRequiredError;

  /// No description provided for @outOfStockError.
  ///
  /// In en, this message translates to:
  /// **'This product is currently out of stock. Please check back later or choose a different product.'**
  String get outOfStockError;

  /// No description provided for @unauthorizedError.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission to perform this action. Please log in with the correct account.'**
  String get unauthorizedError;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Every step counts.'**
  String get loginTitle;

  /// No description provided for @stepRedeem.
  ///
  /// In en, this message translates to:
  /// **'Redeem'**
  String get stepRedeem;

  /// No description provided for @stepCollect.
  ///
  /// In en, this message translates to:
  /// **'Collect'**
  String get stepCollect;

  /// No description provided for @stepMove.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get stepMove;

  /// No description provided for @registerAction.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get registerAction;

  /// No description provided for @loginRewardsHint.
  ///
  /// In en, this message translates to:
  /// **'Every km outdoors turns into leaves you can trade for rewards.'**
  String get loginRewardsHint;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Start your trail.'**
  String get registerTitle;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'you@email.com'**
  String get emailHint;

  /// No description provided for @loginPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Your password'**
  String get loginPasswordHint;

  /// No description provided for @nameHint.
  ///
  /// In en, this message translates to:
  /// **'What should we call you?'**
  String get nameHint;

  /// No description provided for @registerPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Create a password'**
  String get registerPasswordHint;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log in to keep tracking your outdoor activities.'**
  String get loginSubtitle;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @loginAction.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get loginAction;

  /// No description provided for @noAccountQuestion.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get noAccountQuestion;

  /// No description provided for @hasAccountQuestion.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get hasAccountQuestion;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUp;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @defaultErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'An error has occurred.'**
  String get defaultErrorMessage;

  /// No description provided for @dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get moving outdoors and turn every activity into rewards.'**
  String get registerSubtitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navActivities.
  ///
  /// In en, this message translates to:
  /// **'Activities'**
  String get navActivities;

  /// No description provided for @navStore.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get navStore;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greetingEvening;

  /// The user's balance of leaves, the rewards currency.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 leaf} other{{count} leaves}}'**
  String leavesBalance(int count);

  /// No description provided for @co2CardTitle.
  ///
  /// In en, this message translates to:
  /// **'CO₂ avoided this week'**
  String get co2CardTitle;

  /// Car kilometers equivalent to the CO2 avoided.
  ///
  /// In en, this message translates to:
  /// **'≈ {km} km you didn\'t drive'**
  String co2CarDistance(String km);

  /// No description provided for @co2Goal.
  ///
  /// In en, this message translates to:
  /// **'goal {goal} kg'**
  String co2Goal(String goal);

  /// Screen reader label of the weekly goal ring.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of the weekly goal'**
  String co2GoalProgress(int percent);

  /// No description provided for @startActivity.
  ///
  /// In en, this message translates to:
  /// **'Start activity'**
  String get startActivity;

  /// No description provided for @newActivityTitle.
  ///
  /// In en, this message translates to:
  /// **'New activity'**
  String get newActivityTitle;

  /// No description provided for @storeGoalLabel.
  ///
  /// In en, this message translates to:
  /// **'Your goal'**
  String get storeGoalLabel;

  /// No description provided for @storeGoalSeeStore.
  ///
  /// In en, this message translates to:
  /// **'See store'**
  String get storeGoalSeeStore;

  /// Leaves still needed for the store goal (already formatted, e.g. '260 leaves') and the product's price.
  ///
  /// In en, this message translates to:
  /// **'{leaves} to go, of {price}'**
  String storeGoalRemaining(String leaves, String price);

  /// No description provided for @storeGoalReached.
  ///
  /// In en, this message translates to:
  /// **'You have enough leaves, redeem it in the store!'**
  String get storeGoalReached;

  /// No description provided for @storeGoalEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a product as your goal'**
  String get storeGoalEmptyTitle;

  /// No description provided for @storeGoalEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Choose a product in the store and track how many leaves you still need for it.'**
  String get storeGoalEmptyBody;

  /// No description provided for @recentTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get recentTitle;

  /// No description provided for @recentHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get recentHistory;

  /// No description provided for @recentEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your activities show up here. How about starting your first one?'**
  String get recentEmpty;

  /// No description provided for @activityWalking.
  ///
  /// In en, this message translates to:
  /// **'Walk'**
  String get activityWalking;

  /// No description provided for @activityRunning.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get activityRunning;

  /// No description provided for @activityCycling.
  ///
  /// In en, this message translates to:
  /// **'Bike ride'**
  String get activityCycling;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;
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
      <String>['en', 'es', 'pt'].contains(locale.languageCode);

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
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
