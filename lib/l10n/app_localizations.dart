import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('de'),
    Locale('en'),
    Locale('tr'),
  ];

  /// No description provided for @profileAndSettings.
  ///
  /// In de, this message translates to:
  /// **'Profil & Einstellungen'**
  String get profileAndSettings;

  /// No description provided for @registrationDate.
  ///
  /// In de, this message translates to:
  /// **'Registrierungsdatum'**
  String get registrationDate;

  /// No description provided for @lastLogin.
  ///
  /// In de, this message translates to:
  /// **'Letzter Login'**
  String get lastLogin;

  /// No description provided for @logout.
  ///
  /// In de, this message translates to:
  /// **'Abmelden'**
  String get logout;

  /// No description provided for @darkTheme.
  ///
  /// In de, this message translates to:
  /// **'Dunkles Thema'**
  String get darkTheme;

  /// No description provided for @language.
  ///
  /// In de, this message translates to:
  /// **'Sprache'**
  String get language;

  /// No description provided for @welcome.
  ///
  /// In de, this message translates to:
  /// **'Willkommen'**
  String get welcome;

  /// No description provided for @back.
  ///
  /// In de, this message translates to:
  /// **'Zurück!'**
  String get back;

  /// No description provided for @login.
  ///
  /// In de, this message translates to:
  /// **'Einloggen'**
  String get login;

  /// No description provided for @loginWithGoogle.
  ///
  /// In de, this message translates to:
  /// **'Mit Google einloggen'**
  String get loginWithGoogle;

  /// No description provided for @or.
  ///
  /// In de, this message translates to:
  /// **'oder'**
  String get or;

  /// No description provided for @enterEmail.
  ///
  /// In de, this message translates to:
  /// **'E-Mail-Adresse eingeben'**
  String get enterEmail;

  /// No description provided for @enterPassword.
  ///
  /// In de, this message translates to:
  /// **'Passwort eingeben'**
  String get enterPassword;

  /// No description provided for @emailLoginFailed.
  ///
  /// In de, this message translates to:
  /// **'Anmeldung fehlgeschlagen. Bitte überprüfen Sie Ihre Daten.'**
  String get emailLoginFailed;

  /// No description provided for @registrationFailed.
  ///
  /// In de, this message translates to:
  /// **'Registrierung fehlgeschlagen.'**
  String get registrationFailed;

  /// No description provided for @userNotFound.
  ///
  /// In de, this message translates to:
  /// **'Benutzer nicht gefunden.'**
  String get userNotFound;

  /// No description provided for @unknownError.
  ///
  /// In de, this message translates to:
  /// **'Ein unbekannter Fehler ist aufgetreten.'**
  String get unknownError;

  /// No description provided for @noInfo.
  ///
  /// In de, this message translates to:
  /// **'Keine Information'**
  String get noInfo;

  /// No description provided for @nameInfoMissing.
  ///
  /// In de, this message translates to:
  /// **'Name fehlt'**
  String get nameInfoMissing;

  /// No description provided for @emailInfoMissing.
  ///
  /// In de, this message translates to:
  /// **'E-Mail fehlt'**
  String get emailInfoMissing;

  /// No description provided for @homeTitle.
  ///
  /// In de, this message translates to:
  /// **'TripNest'**
  String get homeTitle;

  /// No description provided for @searchTravel.
  ///
  /// In de, this message translates to:
  /// **'Reise suchen...'**
  String get searchTravel;

  /// No description provided for @noResults.
  ///
  /// In de, this message translates to:
  /// **'Keine Ergebnisse.'**
  String get noResults;

  /// No description provided for @english.
  ///
  /// In de, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @german.
  ///
  /// In de, this message translates to:
  /// **'Deutsch'**
  String get german;

  /// No description provided for @turkish.
  ///
  /// In de, this message translates to:
  /// **'Türkisch'**
  String get turkish;

  /// No description provided for @filter.
  ///
  /// In de, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @country.
  ///
  /// In de, this message translates to:
  /// **'Land'**
  String get country;

  /// No description provided for @region.
  ///
  /// In de, this message translates to:
  /// **'Region'**
  String get region;

  /// No description provided for @category.
  ///
  /// In de, this message translates to:
  /// **'Kategorie'**
  String get category;

  /// No description provided for @selectDateRange.
  ///
  /// In de, this message translates to:
  /// **'Datumsbereich auswählen'**
  String get selectDateRange;

  /// No description provided for @dateRange.
  ///
  /// In de, this message translates to:
  /// **'Datumsbereich'**
  String get dateRange;

  /// No description provided for @applyFilter.
  ///
  /// In de, this message translates to:
  /// **'Filter anwenden'**
  String get applyFilter;

  /// No description provided for @dontHaveAccountRegister.
  ///
  /// In de, this message translates to:
  /// **'Kein Konto? Registrieren'**
  String get dontHaveAccountRegister;

  /// No description provided for @register.
  ///
  /// In de, this message translates to:
  /// **'Registrieren'**
  String get register;

  /// No description provided for @fullName.
  ///
  /// In de, this message translates to:
  /// **'Vollständiger Name'**
  String get fullName;

  /// No description provided for @confirmPassword.
  ///
  /// In de, this message translates to:
  /// **'Passwort bestätigen'**
  String get confirmPassword;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In de, this message translates to:
  /// **'Passwörter stimmen nicht überein'**
  String get passwordsDoNotMatch;

  /// No description provided for @alreadyHaveAccountLogin.
  ///
  /// In de, this message translates to:
  /// **'Bereits ein Konto? Anmelden'**
  String get alreadyHaveAccountLogin;

  /// No description provided for @splashDiscoverYour.
  ///
  /// In de, this message translates to:
  /// **'Entdecke dein'**
  String get splashDiscoverYour;

  /// No description provided for @splashNext.
  ///
  /// In de, this message translates to:
  /// **'nächstes'**
  String get splashNext;

  /// No description provided for @splashAdventure.
  ///
  /// In de, this message translates to:
  /// **'Abenteuer.'**
  String get splashAdventure;

  /// No description provided for @splashLetsGo.
  ///
  /// In de, this message translates to:
  /// **'Los Geht’s!'**
  String get splashLetsGo;

  /// No description provided for @dontHaveAccount.
  ///
  /// In de, this message translates to:
  /// **'Noch kein Konto?'**
  String get dontHaveAccount;

  /// No description provided for @registerNow.
  ///
  /// In de, this message translates to:
  /// **'Jetzt registrieren'**
  String get registerNow;

  /// No description provided for @registerTitle.
  ///
  /// In de, this message translates to:
  /// **'Registrieren'**
  String get registerTitle;

  /// No description provided for @planToday.
  ///
  /// In de, this message translates to:
  /// **' Plane heute.'**
  String get planToday;

  /// No description provided for @travelTomorrow.
  ///
  /// In de, this message translates to:
  /// **'Reise morgen!'**
  String get travelTomorrow;

  /// No description provided for @registrationFailedGeneric.
  ///
  /// In de, this message translates to:
  /// **'Ein Fehler ist aufgetreten'**
  String get registrationFailedGeneric;

  /// No description provided for @fullNameHint.
  ///
  /// In de, this message translates to:
  /// **'Vollständiger Name'**
  String get fullNameHint;

  /// No description provided for @emailAddressHint.
  ///
  /// In de, this message translates to:
  /// **'E-Mail-Adresse'**
  String get emailAddressHint;

  /// No description provided for @passwordHint.
  ///
  /// In de, this message translates to:
  /// **'Passwort'**
  String get passwordHint;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In de, this message translates to:
  /// **'Passwort wiederholen'**
  String get confirmPasswordHint;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In de, this message translates to:
  /// **'Schon ein Konto?'**
  String get alreadyHaveAccount;

  /// No description provided for @loginNow.
  ///
  /// In de, this message translates to:
  /// **'Jetzt einloggen'**
  String get loginNow;

  /// No description provided for @profile.
  ///
  /// In de, this message translates to:
  /// **'Profil'**
  String get profile;

  /// No description provided for @categoryLabel.
  ///
  /// In de, this message translates to:
  /// **'Kategorie: '**
  String get categoryLabel;

  /// No description provided for @showMore.
  ///
  /// In de, this message translates to:
  /// **'Mehr anzeigen...'**
  String get showMore;

  /// No description provided for @showLess.
  ///
  /// In de, this message translates to:
  /// **'Weniger anzeigen...'**
  String get showLess;

  /// No description provided for @datePrefix.
  ///
  /// In de, this message translates to:
  /// **'📅 '**
  String get datePrefix;

  /// No description provided for @listView.
  ///
  /// In de, this message translates to:
  /// **'Listenansicht'**
  String get listView;

  /// No description provided for @gridView.
  ///
  /// In de, this message translates to:
  /// **'Rasteransicht'**
  String get gridView;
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
      <String>['de', 'en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
