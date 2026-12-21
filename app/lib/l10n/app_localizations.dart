import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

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
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In de, this message translates to:
  /// **'AutoFinder'**
  String get appTitle;

  /// No description provided for @navSearch.
  ///
  /// In de, this message translates to:
  /// **'Suche'**
  String get navSearch;

  /// No description provided for @navCompare.
  ///
  /// In de, this message translates to:
  /// **'Vergleich'**
  String get navCompare;

  /// No description provided for @navWatchlist.
  ///
  /// In de, this message translates to:
  /// **'Merkliste'**
  String get navWatchlist;

  /// No description provided for @searchHint.
  ///
  /// In de, this message translates to:
  /// **'Marke oder Modell suchen'**
  String get searchHint;

  /// No description provided for @resultsCount.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Fahrzeug} other{{count} Fahrzeuge}}'**
  String resultsCount(int count);

  /// No description provided for @retry.
  ///
  /// In de, this message translates to:
  /// **'Erneut versuchen'**
  String get retry;

  /// No description provided for @noResults.
  ///
  /// In de, this message translates to:
  /// **'Keine Fahrzeuge gefunden'**
  String get noResults;

  /// No description provided for @offline.
  ///
  /// In de, this message translates to:
  /// **'Keine Internetverbindung'**
  String get offline;

  /// No description provided for @loadMoreFailed.
  ///
  /// In de, this message translates to:
  /// **'Laden fehlgeschlagen'**
  String get loadMoreFailed;

  /// No description provided for @connectionFailed.
  ///
  /// In de, this message translates to:
  /// **'Verbindung fehlgeschlagen'**
  String get connectionFailed;

  /// No description provided for @filters.
  ///
  /// In de, this message translates to:
  /// **'Filter'**
  String get filters;

  /// No description provided for @filtersActive.
  ///
  /// In de, this message translates to:
  /// **'Filter · {count}'**
  String filtersActive(int count);

  /// No description provided for @showResults.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Fahrzeug anzeigen} other{{count} Fahrzeuge anzeigen}}'**
  String showResults(int count);

  /// No description provided for @showResultsUnknown.
  ///
  /// In de, this message translates to:
  /// **'Ergebnisse anzeigen'**
  String get showResultsUnknown;

  /// No description provided for @reset.
  ///
  /// In de, this message translates to:
  /// **'Zurücksetzen'**
  String get reset;

  /// No description provided for @resetFilters.
  ///
  /// In de, this message translates to:
  /// **'Filter zurücksetzen'**
  String get resetFilters;

  /// No description provided for @quickPriceMax.
  ///
  /// In de, this message translates to:
  /// **'Bis {price}'**
  String quickPriceMax(String price);

  /// No description provided for @price.
  ///
  /// In de, this message translates to:
  /// **'Preis'**
  String get price;

  /// No description provided for @firstRegistration.
  ///
  /// In de, this message translates to:
  /// **'Erstzulassung'**
  String get firstRegistration;

  /// No description provided for @mileage.
  ///
  /// In de, this message translates to:
  /// **'Kilometerstand'**
  String get mileage;

  /// No description provided for @fuel.
  ///
  /// In de, this message translates to:
  /// **'Kraftstoff'**
  String get fuel;

  /// No description provided for @transmission.
  ///
  /// In de, this message translates to:
  /// **'Getriebe'**
  String get transmission;

  /// No description provided for @fuelPetrol.
  ///
  /// In de, this message translates to:
  /// **'Benzin'**
  String get fuelPetrol;

  /// No description provided for @fuelDiesel.
  ///
  /// In de, this message translates to:
  /// **'Diesel'**
  String get fuelDiesel;

  /// No description provided for @fuelElectric.
  ///
  /// In de, this message translates to:
  /// **'Elektro'**
  String get fuelElectric;

  /// No description provided for @fuelHybrid.
  ///
  /// In de, this message translates to:
  /// **'Hybrid'**
  String get fuelHybrid;

  /// No description provided for @transmissionAll.
  ///
  /// In de, this message translates to:
  /// **'Alle'**
  String get transmissionAll;

  /// No description provided for @transmissionManual.
  ///
  /// In de, this message translates to:
  /// **'Manuell'**
  String get transmissionManual;

  /// No description provided for @transmissionAutomatic.
  ///
  /// In de, this message translates to:
  /// **'Automatik'**
  String get transmissionAutomatic;

  /// No description provided for @sortNewest.
  ///
  /// In de, this message translates to:
  /// **'Neueste zuerst'**
  String get sortNewest;

  /// No description provided for @sortPriceAsc.
  ///
  /// In de, this message translates to:
  /// **'Preis aufsteigend'**
  String get sortPriceAsc;

  /// No description provided for @sortPriceDesc.
  ///
  /// In de, this message translates to:
  /// **'Preis absteigend'**
  String get sortPriceDesc;

  /// No description provided for @sortMileageAsc.
  ///
  /// In de, this message translates to:
  /// **'Kilometerstand aufsteigend'**
  String get sortMileageAsc;

  /// No description provided for @share.
  ///
  /// In de, this message translates to:
  /// **'Teilen'**
  String get share;

  /// No description provided for @linkCopied.
  ///
  /// In de, this message translates to:
  /// **'Link kopiert'**
  String get linkCopied;

  /// No description provided for @shareText.
  ///
  /// In de, this message translates to:
  /// **'{title} für {price} auf AutoFinder: {link}'**
  String shareText(String title, String price, String link);

  /// No description provided for @galleryIndicator.
  ///
  /// In de, this message translates to:
  /// **'{current} / {total}'**
  String galleryIndicator(int current, int total);

  /// No description provided for @priceDropSince.
  ///
  /// In de, this message translates to:
  /// **'↓ {amount} seit {date}'**
  String priceDropSince(String amount, String date);

  /// No description provided for @priceRiseSince.
  ///
  /// In de, this message translates to:
  /// **'↑ {amount} seit {date}'**
  String priceRiseSince(String amount, String date);

  /// No description provided for @priceDropShort.
  ///
  /// In de, this message translates to:
  /// **'↓ {amount}'**
  String priceDropShort(String amount);

  /// No description provided for @priceRiseShort.
  ///
  /// In de, this message translates to:
  /// **'↑ {amount}'**
  String priceRiseShort(String amount);

  /// No description provided for @priceUnchanged.
  ///
  /// In de, this message translates to:
  /// **'Preis unverändert'**
  String get priceUnchanged;

  /// No description provided for @power.
  ///
  /// In de, this message translates to:
  /// **'Leistung'**
  String get power;

  /// No description provided for @color.
  ///
  /// In de, this message translates to:
  /// **'Farbe'**
  String get color;

  /// No description provided for @consumption.
  ///
  /// In de, this message translates to:
  /// **'Verbrauch'**
  String get consumption;

  /// No description provided for @make.
  ///
  /// In de, this message translates to:
  /// **'Marke'**
  String get make;

  /// No description provided for @model.
  ///
  /// In de, this message translates to:
  /// **'Modell'**
  String get model;

  /// No description provided for @variant.
  ///
  /// In de, this message translates to:
  /// **'Variante'**
  String get variant;

  /// No description provided for @listedAt.
  ///
  /// In de, this message translates to:
  /// **'Inseriert am'**
  String get listedAt;

  /// No description provided for @priceHistory.
  ///
  /// In de, this message translates to:
  /// **'Preisverlauf'**
  String get priceHistory;

  /// No description provided for @lastDays.
  ///
  /// In de, this message translates to:
  /// **'Letzte {days} Tage'**
  String lastDays(int days);

  /// No description provided for @today.
  ///
  /// In de, this message translates to:
  /// **'Heute'**
  String get today;

  /// No description provided for @chartTooltip.
  ///
  /// In de, this message translates to:
  /// **'{date} · {price}'**
  String chartTooltip(String date, String price);

  /// No description provided for @description.
  ///
  /// In de, this message translates to:
  /// **'Beschreibung'**
  String get description;

  /// No description provided for @noDescription.
  ///
  /// In de, this message translates to:
  /// **'Keine Beschreibung vorhanden'**
  String get noDescription;

  /// No description provided for @detailsAndSpecs.
  ///
  /// In de, this message translates to:
  /// **'Ausstattung & Details'**
  String get detailsAndSpecs;

  /// No description provided for @distanceAway.
  ///
  /// In de, this message translates to:
  /// **'ca. {km} km entfernt'**
  String distanceAway(String km);

  /// No description provided for @valueMissing.
  ///
  /// In de, this message translates to:
  /// **'–'**
  String get valueMissing;

  /// No description provided for @compareAction.
  ///
  /// In de, this message translates to:
  /// **'Vergleichen'**
  String get compareAction;

  /// No description provided for @inCompare.
  ///
  /// In de, this message translates to:
  /// **'Im Vergleich ✓'**
  String get inCompare;

  /// No description provided for @priceAlertActivate.
  ///
  /// In de, this message translates to:
  /// **'Preisalarm aktivieren'**
  String get priceAlertActivate;

  /// No description provided for @priceAlertActive.
  ///
  /// In de, this message translates to:
  /// **'Preisalarm aktiv'**
  String get priceAlertActive;

  /// No description provided for @priceAlertDeactivate.
  ///
  /// In de, this message translates to:
  /// **'Preisalarm beenden'**
  String get priceAlertDeactivate;

  /// No description provided for @sold.
  ///
  /// In de, this message translates to:
  /// **'Verkauft'**
  String get sold;

  /// No description provided for @carNotFound.
  ///
  /// In de, this message translates to:
  /// **'Fahrzeug nicht gefunden'**
  String get carNotFound;

  /// No description provided for @toSearch.
  ///
  /// In de, this message translates to:
  /// **'Zur Suche'**
  String get toSearch;

  /// No description provided for @compareAdded.
  ///
  /// In de, this message translates to:
  /// **'Zum Vergleich hinzugefügt ({count}/{max})'**
  String compareAdded(int count, int max);

  /// No description provided for @compareAlreadyAdded.
  ///
  /// In de, this message translates to:
  /// **'Bereits im Vergleich'**
  String get compareAlreadyAdded;

  /// No description provided for @compareLimitReached.
  ///
  /// In de, this message translates to:
  /// **'Maximal {max} Fahrzeuge vergleichen'**
  String compareLimitReached(int max);

  /// No description provided for @compareRemoved.
  ///
  /// In de, this message translates to:
  /// **'Aus dem Vergleich entfernt'**
  String get compareRemoved;

  /// No description provided for @view.
  ///
  /// In de, this message translates to:
  /// **'Ansehen'**
  String get view;

  /// No description provided for @compareAdd.
  ///
  /// In de, this message translates to:
  /// **'Zum Vergleich hinzufügen'**
  String get compareAdd;

  /// No description provided for @compareRemove.
  ///
  /// In de, this message translates to:
  /// **'Aus dem Vergleich entfernen'**
  String get compareRemove;

  /// No description provided for @compareSubtitle.
  ///
  /// In de, this message translates to:
  /// **'{count} von {max} Fahrzeugen'**
  String compareSubtitle(int count, int max);

  /// No description provided for @onlyDifferences.
  ///
  /// In de, this message translates to:
  /// **'Nur Unterschiede'**
  String get onlyDifferences;

  /// No description provided for @bestValue.
  ///
  /// In de, this message translates to:
  /// **'✓ Bestwert'**
  String get bestValue;

  /// No description provided for @compareEmpty.
  ///
  /// In de, this message translates to:
  /// **'Füge mindestens 2 Fahrzeuge hinzu'**
  String get compareEmpty;

  /// No description provided for @compareSpecs.
  ///
  /// In de, this message translates to:
  /// **'Ausstattung & Daten'**
  String get compareSpecs;

  /// No description provided for @priceAlertTitle.
  ///
  /// In de, this message translates to:
  /// **'Preisalarm'**
  String get priceAlertTitle;

  /// No description provided for @priceAlertExplanation.
  ///
  /// In de, this message translates to:
  /// **'Wir benachrichtigen dich, sobald der Preis sinkt oder das Fahrzeug verkauft ist.'**
  String get priceAlertExplanation;

  /// No description provided for @cancel.
  ///
  /// In de, this message translates to:
  /// **'Abbrechen'**
  String get cancel;

  /// No description provided for @continueLabel.
  ///
  /// In de, this message translates to:
  /// **'Weiter'**
  String get continueLabel;

  /// No description provided for @notificationsDisabled.
  ///
  /// In de, this message translates to:
  /// **'Benachrichtigungen sind deaktiviert'**
  String get notificationsDisabled;

  /// No description provided for @openSettings.
  ///
  /// In de, this message translates to:
  /// **'Einstellungen öffnen'**
  String get openSettings;

  /// No description provided for @watchlistCount.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Preisalarm} other{{count} Preisalarme}}'**
  String watchlistCount(int count);

  /// No description provided for @dropSinceSubscribe.
  ///
  /// In de, this message translates to:
  /// **'↓ {amount} seit Abo'**
  String dropSinceSubscribe(String amount);

  /// No description provided for @riseSinceSubscribe.
  ///
  /// In de, this message translates to:
  /// **'↑ {amount} seit Abo'**
  String riseSinceSubscribe(String amount);

  /// No description provided for @unsubscribe.
  ///
  /// In de, this message translates to:
  /// **'Abo beenden'**
  String get unsubscribe;

  /// No description provided for @priceAlertEnded.
  ///
  /// In de, this message translates to:
  /// **'Preisalarm beendet'**
  String get priceAlertEnded;

  /// No description provided for @priceAlertActivated.
  ///
  /// In de, this message translates to:
  /// **'Preisalarm aktiviert'**
  String get priceAlertActivated;

  /// No description provided for @undo.
  ///
  /// In de, this message translates to:
  /// **'Rückgängig'**
  String get undo;

  /// No description provided for @watchlistEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Preisalarme'**
  String get watchlistEmpty;

  /// No description provided for @discoverCars.
  ///
  /// In de, this message translates to:
  /// **'Fahrzeuge entdecken'**
  String get discoverCars;

  /// No description provided for @priceChanged.
  ///
  /// In de, this message translates to:
  /// **'Preis geändert'**
  String get priceChanged;

  /// No description provided for @actionFailed.
  ///
  /// In de, this message translates to:
  /// **'Das hat nicht geklappt. Bitte versuch es erneut.'**
  String get actionFailed;

  /// No description provided for @anyValue.
  ///
  /// In de, this message translates to:
  /// **'Alle'**
  String get anyValue;

  /// No description provided for @searchMakes.
  ///
  /// In de, this message translates to:
  /// **'Marke suchen'**
  String get searchMakes;

  /// No description provided for @searchModels.
  ///
  /// In de, this message translates to:
  /// **'Modell suchen'**
  String get searchModels;

  /// No description provided for @selectMakeFirst.
  ///
  /// In de, this message translates to:
  /// **'Wähle zuerst eine Marke'**
  String get selectMakeFirst;

  /// No description provided for @apply.
  ///
  /// In de, this message translates to:
  /// **'Übernehmen'**
  String get apply;

  /// No description provided for @noOptions.
  ///
  /// In de, this message translates to:
  /// **'Keine Treffer'**
  String get noOptions;

  /// No description provided for @selectedCount.
  ///
  /// In de, this message translates to:
  /// **'{count} ausgewählt'**
  String selectedCount(int count);

  /// No description provided for @navSettings.
  ///
  /// In de, this message translates to:
  /// **'Einstellungen'**
  String get navSettings;

  /// No description provided for @welcomeSkip.
  ///
  /// In de, this message translates to:
  /// **'Überspringen'**
  String get welcomeSkip;

  /// No description provided for @welcomeTitle.
  ///
  /// In de, this message translates to:
  /// **'Dein nächstes Auto. Ohne Preis-Überraschungen.'**
  String get welcomeTitle;

  /// No description provided for @welcomeText.
  ///
  /// In de, this message translates to:
  /// **'Finde Gebrauchtwagen in Deutschland bis 30.000 €, behalte Preisänderungen im Blick und vergleiche Favoriten direkt.'**
  String get welcomeText;

  /// No description provided for @welcomeSearchTitle.
  ///
  /// In de, this message translates to:
  /// **'Gezielt suchen'**
  String get welcomeSearchTitle;

  /// No description provided for @welcomeSearchText.
  ///
  /// In de, this message translates to:
  /// **'Preis, Kilometerstand und Baujahr sofort auf jeder Karte – mit präzisen Filtern.'**
  String get welcomeSearchText;

  /// No description provided for @welcomeAlertsTitle.
  ///
  /// In de, this message translates to:
  /// **'Preisalarme erhalten'**
  String get welcomeAlertsTitle;

  /// No description provided for @welcomeAlertsText.
  ///
  /// In de, this message translates to:
  /// **'Wir benachrichtigen dich sofort, sobald der Preis sinkt oder das Fahrzeug verkauft ist.'**
  String get welcomeAlertsText;

  /// No description provided for @welcomeCompareTitle.
  ///
  /// In de, this message translates to:
  /// **'Direkt vergleichen'**
  String get welcomeCompareTitle;

  /// No description provided for @welcomeCompareText.
  ///
  /// In de, this message translates to:
  /// **'Bis zu 4 Fahrzeuge nebeneinander mit automatischer Bestwert-Markierung.'**
  String get welcomeCompareText;

  /// No description provided for @welcomeStart.
  ///
  /// In de, this message translates to:
  /// **'Suche starten'**
  String get welcomeStart;

  /// No description provided for @welcomeNoAccount.
  ///
  /// In de, this message translates to:
  /// **'Ohne Registrierung direkt nutzbar'**
  String get welcomeNoAccount;

  /// No description provided for @promotions.
  ///
  /// In de, this message translates to:
  /// **'Aktionen und Angebote'**
  String get promotions;

  /// No description provided for @promotionSource.
  ///
  /// In de, this message translates to:
  /// **'AutoFinder · {title}'**
  String promotionSource(String title);

  /// No description provided for @promotionShareText.
  ///
  /// In de, this message translates to:
  /// **'{title} auf AutoFinder: {link}'**
  String promotionShareText(String title, String link);

  /// No description provided for @promotionLinkCopied.
  ///
  /// In de, this message translates to:
  /// **'Aktions-Link kopiert'**
  String get promotionLinkCopied;

  /// No description provided for @promotionShare.
  ///
  /// In de, this message translates to:
  /// **'Aktion teilen'**
  String get promotionShare;

  /// No description provided for @promotionsEmpty.
  ///
  /// In de, this message translates to:
  /// **'Gerade keine Aktionen'**
  String get promotionsEmpty;

  /// No description provided for @close.
  ///
  /// In de, this message translates to:
  /// **'Schließen'**
  String get close;

  /// No description provided for @photoOpen.
  ///
  /// In de, this message translates to:
  /// **'Foto im Vollbild anzeigen'**
  String get photoOpen;

  /// No description provided for @equipmentExpandAll.
  ///
  /// In de, this message translates to:
  /// **'Alle öffnen'**
  String get equipmentExpandAll;

  /// No description provided for @equipmentCollapseAll.
  ///
  /// In de, this message translates to:
  /// **'Alle schließen'**
  String get equipmentCollapseAll;

  /// No description provided for @equipmentComfort.
  ///
  /// In de, this message translates to:
  /// **'Komfort'**
  String get equipmentComfort;

  /// No description provided for @equipmentMultimedia.
  ///
  /// In de, this message translates to:
  /// **'Multimedia'**
  String get equipmentMultimedia;

  /// No description provided for @equipmentSafety.
  ///
  /// In de, this message translates to:
  /// **'Sicherheit'**
  String get equipmentSafety;

  /// No description provided for @equipmentTransmission.
  ///
  /// In de, this message translates to:
  /// **'Getriebe'**
  String get equipmentTransmission;

  /// No description provided for @equipmentEnvironment.
  ///
  /// In de, this message translates to:
  /// **'Umwelt'**
  String get equipmentEnvironment;

  /// No description provided for @equipmentExtras.
  ///
  /// In de, this message translates to:
  /// **'Extras'**
  String get equipmentExtras;

  /// No description provided for @equipmentOther.
  ///
  /// In de, this message translates to:
  /// **'Weiteres'**
  String get equipmentOther;

  /// No description provided for @sellerPrivate.
  ///
  /// In de, this message translates to:
  /// **'Privatanbieter'**
  String get sellerPrivate;

  /// No description provided for @sellerDealer.
  ///
  /// In de, this message translates to:
  /// **'Händler'**
  String get sellerDealer;

  /// No description provided for @call.
  ///
  /// In de, this message translates to:
  /// **'Telefonieren'**
  String get call;

  /// No description provided for @callFailed.
  ///
  /// In de, this message translates to:
  /// **'Anruf nicht möglich. Nummer: {phone}'**
  String callFailed(String phone);

  /// No description provided for @inquire.
  ///
  /// In de, this message translates to:
  /// **'Auto anfragen'**
  String get inquire;

  /// No description provided for @inquiryMessageLabel.
  ///
  /// In de, this message translates to:
  /// **'Nachricht an den Anbieter'**
  String get inquiryMessageLabel;

  /// No description provided for @inquiryTemplate.
  ///
  /// In de, this message translates to:
  /// **'Hallo, ist der {title} noch verfügbar? Wann wäre eine Besichtigung möglich?'**
  String inquiryTemplate(String title);

  /// No description provided for @inquirySend.
  ///
  /// In de, this message translates to:
  /// **'Anfrage senden'**
  String get inquirySend;

  /// No description provided for @inquirySent.
  ///
  /// In de, this message translates to:
  /// **'Anfrage an Anbieter gesendet'**
  String get inquirySent;

  /// No description provided for @settingsNotifications.
  ///
  /// In de, this message translates to:
  /// **'Mitteilungen'**
  String get settingsNotifications;

  /// No description provided for @settingsPush.
  ///
  /// In de, this message translates to:
  /// **'Preisalarme (Push)'**
  String get settingsPush;

  /// No description provided for @settingsPushHint.
  ///
  /// In de, this message translates to:
  /// **'Bei Preissenkung oder Verkauf'**
  String get settingsPushHint;

  /// No description provided for @settingsMinSaving.
  ///
  /// In de, this message translates to:
  /// **'Mindest-Ersparnis'**
  String get settingsMinSaving;

  /// No description provided for @settingsMinSavingAll.
  ///
  /// In de, this message translates to:
  /// **'Alle Beträge melden'**
  String get settingsMinSavingAll;

  /// No description provided for @settingsMinSavingFrom.
  ///
  /// In de, this message translates to:
  /// **'Ab {amount} melden'**
  String settingsMinSavingFrom(String amount);

  /// No description provided for @settingsAppearance.
  ///
  /// In de, this message translates to:
  /// **'Sprache'**
  String get settingsAppearance;

  /// No description provided for @settingsLanguage.
  ///
  /// In de, this message translates to:
  /// **'Sprache & Region'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageValue.
  ///
  /// In de, this message translates to:
  /// **'Deutsch (Deutschland · EUR)'**
  String get settingsLanguageValue;

  /// No description provided for @settingsData.
  ///
  /// In de, this message translates to:
  /// **'Daten & App'**
  String get settingsData;

  /// No description provided for @settingsClearCompare.
  ///
  /// In de, this message translates to:
  /// **'Vergleichsliste leeren'**
  String get settingsClearCompare;

  /// No description provided for @settingsCompareCount.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =0{Keine Fahrzeuge gespeichert} =1{1 Fahrzeug lokal gespeichert} other{{count} Fahrzeuge lokal gespeichert}}'**
  String settingsCompareCount(int count);

  /// No description provided for @settingsCompareCleared.
  ///
  /// In de, this message translates to:
  /// **'Vergleichsliste geleert'**
  String get settingsCompareCleared;

  /// No description provided for @settingsIntro.
  ///
  /// In de, this message translates to:
  /// **'App-Einführung ansehen'**
  String get settingsIntro;

  /// No description provided for @settingsAppInfo.
  ///
  /// In de, this message translates to:
  /// **'AutoFinder v{version} · Geräte-ID {id}'**
  String settingsAppInfo(String version, String id);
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
      <String>['de', 'en'].contains(locale.languageCode);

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
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
