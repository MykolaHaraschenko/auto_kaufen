// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'AutoFinder';

  @override
  String get navSearch => 'Suche';

  @override
  String get navCompare => 'Vergleich';

  @override
  String get navWatchlist => 'Merkliste';

  @override
  String get searchHint => 'Marke oder Modell suchen';

  @override
  String resultsCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Fahrzeuge',
      one: '1 Fahrzeug',
    );
    return '$_temp0';
  }

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get noResults => 'Keine Fahrzeuge gefunden';

  @override
  String get offline => 'Keine Internetverbindung';

  @override
  String get loadMoreFailed => 'Laden fehlgeschlagen';

  @override
  String get connectionFailed => 'Verbindung fehlgeschlagen';

  @override
  String get filters => 'Filter';

  @override
  String filtersActive(int count) {
    return 'Filter · $count';
  }

  @override
  String showResults(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Fahrzeuge anzeigen',
      one: '1 Fahrzeug anzeigen',
    );
    return '$_temp0';
  }

  @override
  String get showResultsUnknown => 'Ergebnisse anzeigen';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get resetFilters => 'Filter zurücksetzen';

  @override
  String quickPriceMax(String price) {
    return 'Bis $price';
  }

  @override
  String get price => 'Preis';

  @override
  String get firstRegistration => 'Erstzulassung';

  @override
  String get mileage => 'Kilometerstand';

  @override
  String get fuel => 'Kraftstoff';

  @override
  String get transmission => 'Getriebe';

  @override
  String get fuelPetrol => 'Benzin';

  @override
  String get fuelDiesel => 'Diesel';

  @override
  String get fuelElectric => 'Elektro';

  @override
  String get fuelHybrid => 'Hybrid';

  @override
  String get transmissionAll => 'Alle';

  @override
  String get transmissionManual => 'Manuell';

  @override
  String get transmissionAutomatic => 'Automatik';

  @override
  String get sortNewest => 'Neueste zuerst';

  @override
  String get sortPriceAsc => 'Preis aufsteigend';

  @override
  String get sortPriceDesc => 'Preis absteigend';

  @override
  String get sortMileageAsc => 'Kilometerstand aufsteigend';

  @override
  String get share => 'Teilen';

  @override
  String get linkCopied => 'Link kopiert';

  @override
  String shareText(String title, String price, String link) {
    return '$title für $price auf AutoFinder: $link';
  }

  @override
  String galleryIndicator(int current, int total) {
    return '$current / $total';
  }

  @override
  String priceDropSince(String amount, String date) {
    return '↓ $amount seit $date';
  }

  @override
  String priceRiseSince(String amount, String date) {
    return '↑ $amount seit $date';
  }

  @override
  String priceDropShort(String amount) {
    return '↓ $amount';
  }

  @override
  String priceRiseShort(String amount) {
    return '↑ $amount';
  }

  @override
  String get priceUnchanged => 'Preis unverändert';

  @override
  String get power => 'Leistung';

  @override
  String get color => 'Farbe';

  @override
  String get consumption => 'Verbrauch';

  @override
  String get make => 'Marke';

  @override
  String get model => 'Modell';

  @override
  String get variant => 'Variante';

  @override
  String get listedAt => 'Inseriert am';

  @override
  String get priceHistory => 'Preisverlauf';

  @override
  String lastDays(int days) {
    return 'Letzte $days Tage';
  }

  @override
  String get today => 'Heute';

  @override
  String chartTooltip(String date, String price) {
    return '$date · $price';
  }

  @override
  String get description => 'Beschreibung';

  @override
  String get noDescription => 'Keine Beschreibung vorhanden';

  @override
  String get detailsAndSpecs => 'Ausstattung & Details';

  @override
  String distanceAway(String km) {
    return 'ca. $km km entfernt';
  }

  @override
  String get valueMissing => '–';

  @override
  String get compareAction => 'Vergleichen';

  @override
  String get inCompare => 'Im Vergleich ✓';

  @override
  String get priceAlertActivate => 'Preisalarm aktivieren';

  @override
  String get priceAlertActive => 'Preisalarm aktiv';

  @override
  String get priceAlertDeactivate => 'Preisalarm beenden';

  @override
  String get sold => 'Verkauft';

  @override
  String get carNotFound => 'Fahrzeug nicht gefunden';

  @override
  String get toSearch => 'Zur Suche';

  @override
  String compareAdded(int count, int max) {
    return 'Zum Vergleich hinzugefügt ($count/$max)';
  }

  @override
  String get compareAlreadyAdded => 'Bereits im Vergleich';

  @override
  String compareLimitReached(int max) {
    return 'Maximal $max Fahrzeuge vergleichen';
  }

  @override
  String get compareRemoved => 'Aus dem Vergleich entfernt';

  @override
  String get view => 'Ansehen';

  @override
  String get compareAdd => 'Zum Vergleich hinzufügen';

  @override
  String get compareRemove => 'Aus dem Vergleich entfernen';

  @override
  String compareSubtitle(int count, int max) {
    return '$count von $max Fahrzeugen';
  }

  @override
  String get onlyDifferences => 'Nur Unterschiede';

  @override
  String get bestValue => '✓ Bestwert';

  @override
  String get compareEmpty => 'Füge mindestens 2 Fahrzeuge hinzu';

  @override
  String get compareSpecs => 'Ausstattung & Daten';

  @override
  String get priceAlertTitle => 'Preisalarm';

  @override
  String get priceAlertExplanation =>
      'Wir benachrichtigen dich, sobald der Preis sinkt oder das Fahrzeug verkauft ist.';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get notificationsDisabled => 'Benachrichtigungen sind deaktiviert';

  @override
  String get openSettings => 'Einstellungen öffnen';

  @override
  String watchlistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Preisalarme',
      one: '1 Preisalarm',
    );
    return '$_temp0';
  }

  @override
  String dropSinceSubscribe(String amount) {
    return '↓ $amount seit Abo';
  }

  @override
  String riseSinceSubscribe(String amount) {
    return '↑ $amount seit Abo';
  }

  @override
  String get unsubscribe => 'Abo beenden';

  @override
  String get priceAlertEnded => 'Preisalarm beendet';

  @override
  String get priceAlertActivated => 'Preisalarm aktiviert';

  @override
  String get undo => 'Rückgängig';

  @override
  String get watchlistEmpty => 'Noch keine Preisalarme';

  @override
  String get discoverCars => 'Fahrzeuge entdecken';

  @override
  String get priceChanged => 'Preis geändert';

  @override
  String get actionFailed => 'Das hat nicht geklappt. Bitte versuch es erneut.';

  @override
  String get anyValue => 'Alle';

  @override
  String get searchMakes => 'Marke suchen';

  @override
  String get searchModels => 'Modell suchen';

  @override
  String get selectMakeFirst => 'Wähle zuerst eine Marke';

  @override
  String get apply => 'Übernehmen';

  @override
  String get noOptions => 'Keine Treffer';

  @override
  String selectedCount(int count) {
    return '$count ausgewählt';
  }

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get welcomeSkip => 'Überspringen';

  @override
  String get welcomeTitle => 'Dein nächstes Auto. Ohne Preis-Überraschungen.';

  @override
  String get welcomeText =>
      'Finde Gebrauchtwagen in Deutschland bis 30.000 €, behalte Preisänderungen im Blick und vergleiche Favoriten direkt.';

  @override
  String get welcomeSearchTitle => 'Gezielt suchen';

  @override
  String get welcomeSearchText =>
      'Preis, Kilometerstand und Baujahr sofort auf jeder Karte – mit präzisen Filtern.';

  @override
  String get welcomeAlertsTitle => 'Preisalarme erhalten';

  @override
  String get welcomeAlertsText =>
      'Wir benachrichtigen dich sofort, sobald der Preis sinkt oder das Fahrzeug verkauft ist.';

  @override
  String get welcomeCompareTitle => 'Direkt vergleichen';

  @override
  String get welcomeCompareText =>
      'Bis zu 4 Fahrzeuge nebeneinander mit automatischer Bestwert-Markierung.';

  @override
  String get welcomeStart => 'Suche starten';

  @override
  String get welcomeNoAccount => 'Ohne Registrierung direkt nutzbar';

  @override
  String get promotions => 'Aktionen und Angebote';

  @override
  String promotionSource(String title) {
    return 'AutoFinder · $title';
  }

  @override
  String promotionShareText(String title, String link) {
    return '$title auf AutoFinder: $link';
  }

  @override
  String get promotionLinkCopied => 'Aktions-Link kopiert';

  @override
  String get promotionShare => 'Aktion teilen';

  @override
  String get promotionsEmpty => 'Gerade keine Aktionen';

  @override
  String get close => 'Schließen';

  @override
  String get photoOpen => 'Foto im Vollbild anzeigen';

  @override
  String get equipmentExpandAll => 'Alle öffnen';

  @override
  String get equipmentCollapseAll => 'Alle schließen';

  @override
  String get equipmentComfort => 'Komfort';

  @override
  String get equipmentMultimedia => 'Multimedia';

  @override
  String get equipmentSafety => 'Sicherheit';

  @override
  String get equipmentTransmission => 'Getriebe';

  @override
  String get equipmentEnvironment => 'Umwelt';

  @override
  String get equipmentExtras => 'Extras';

  @override
  String get equipmentOther => 'Weiteres';

  @override
  String get sellerPrivate => 'Privatanbieter';

  @override
  String get sellerDealer => 'Händler';

  @override
  String get call => 'Telefonieren';

  @override
  String callFailed(String phone) {
    return 'Anruf nicht möglich. Nummer: $phone';
  }

  @override
  String get inquire => 'Auto anfragen';

  @override
  String get inquiryMessageLabel => 'Nachricht an den Anbieter';

  @override
  String inquiryTemplate(String title) {
    return 'Hallo, ist der $title noch verfügbar? Wann wäre eine Besichtigung möglich?';
  }

  @override
  String get inquirySend => 'Anfrage senden';

  @override
  String get inquirySent => 'Anfrage an Anbieter gesendet';

  @override
  String get settingsNotifications => 'Mitteilungen';

  @override
  String get settingsPush => 'Preisalarme (Push)';

  @override
  String get settingsPushHint => 'Bei Preissenkung oder Verkauf';

  @override
  String get settingsMinSaving => 'Mindest-Ersparnis';

  @override
  String get settingsMinSavingAll => 'Alle Beträge melden';

  @override
  String settingsMinSavingFrom(String amount) {
    return 'Ab $amount melden';
  }

  @override
  String get settingsAppearance => 'Sprache';

  @override
  String get settingsLanguage => 'Sprache & Region';

  @override
  String get settingsLanguageValue => 'Deutsch (Deutschland · EUR)';

  @override
  String get settingsData => 'Daten & App';

  @override
  String get settingsClearCompare => 'Vergleichsliste leeren';

  @override
  String settingsCompareCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fahrzeuge lokal gespeichert',
      one: '1 Fahrzeug lokal gespeichert',
      zero: 'Keine Fahrzeuge gespeichert',
    );
    return '$_temp0';
  }

  @override
  String get settingsCompareCleared => 'Vergleichsliste geleert';

  @override
  String get settingsIntro => 'App-Einführung ansehen';

  @override
  String settingsAppInfo(String version, String id) {
    return 'AutoFinder v$version · Geräte-ID $id';
  }
}
