// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'AutoFinder';

  @override
  String get navSearch => 'Search';

  @override
  String get navCompare => 'Compare';

  @override
  String get navWatchlist => 'Watchlist';

  @override
  String get searchHint => 'Search make or model';

  @override
  String resultsCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString vehicles',
      one: '1 vehicle',
    );
    return '$_temp0';
  }

  @override
  String get retry => 'Try again';

  @override
  String get noResults => 'No vehicles found';

  @override
  String get offline => 'No internet connection';

  @override
  String get loadMoreFailed => 'Load failed';

  @override
  String get connectionFailed => 'Connection failed';

  @override
  String get filters => 'Filters';

  @override
  String filtersActive(int count) {
    return 'Filters · $count';
  }

  @override
  String showResults(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $countString vehicles',
      one: 'Show 1 vehicle',
    );
    return '$_temp0';
  }

  @override
  String get showResultsUnknown => 'Show results';

  @override
  String get reset => 'Reset';

  @override
  String get resetFilters => 'Reset filters';

  @override
  String quickPriceMax(String price) {
    return 'Up to $price';
  }

  @override
  String get price => 'Price';

  @override
  String get firstRegistration => 'First registration';

  @override
  String get mileage => 'Mileage';

  @override
  String get fuel => 'Fuel';

  @override
  String get transmission => 'Transmission';

  @override
  String get fuelPetrol => 'Petrol';

  @override
  String get fuelDiesel => 'Diesel';

  @override
  String get fuelElectric => 'Electric';

  @override
  String get fuelHybrid => 'Hybrid';

  @override
  String get transmissionAll => 'All';

  @override
  String get transmissionManual => 'Manual';

  @override
  String get transmissionAutomatic => 'Automatic';

  @override
  String get sortNewest => 'Newest first';

  @override
  String get sortPriceAsc => 'Price: low to high';

  @override
  String get sortPriceDesc => 'Price: high to low';

  @override
  String get sortMileageAsc => 'Mileage: low to high';

  @override
  String get share => 'Share';

  @override
  String get linkCopied => 'Link copied';

  @override
  String shareText(String title, String price, String link) {
    return '$title for $price on AutoFinder: $link';
  }

  @override
  String galleryIndicator(int current, int total) {
    return '$current / $total';
  }

  @override
  String priceDropSince(String amount, String date) {
    return '↓ $amount since $date';
  }

  @override
  String priceRiseSince(String amount, String date) {
    return '↑ $amount since $date';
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
  String get priceUnchanged => 'Price unchanged';

  @override
  String get power => 'Power';

  @override
  String get color => 'Colour';

  @override
  String get consumption => 'Consumption';

  @override
  String get make => 'Make';

  @override
  String get model => 'Model';

  @override
  String get variant => 'Variant';

  @override
  String get listedAt => 'Listed on';

  @override
  String get priceHistory => 'Price history';

  @override
  String lastDays(int days) {
    return 'Last $days days';
  }

  @override
  String get today => 'Today';

  @override
  String chartTooltip(String date, String price) {
    return '$date · $price';
  }

  @override
  String get description => 'Description';

  @override
  String get noDescription => 'No description available';

  @override
  String get detailsAndSpecs => 'Equipment & details';

  @override
  String distanceAway(String km) {
    return 'approx. $km km away';
  }

  @override
  String get valueMissing => '–';

  @override
  String get compareAction => 'Compare';

  @override
  String get inCompare => 'In comparison ✓';

  @override
  String get priceAlertActivate => 'Activate price alert';

  @override
  String get priceAlertActive => 'Price alert active';

  @override
  String get priceAlertDeactivate => 'Stop price alert';

  @override
  String get sold => 'Sold';

  @override
  String get carNotFound => 'Vehicle not found';

  @override
  String get toSearch => 'Go to search';

  @override
  String compareAdded(int count, int max) {
    return 'Added to comparison ($count/$max)';
  }

  @override
  String get compareAlreadyAdded => 'Already in comparison';

  @override
  String compareLimitReached(int max) {
    return 'Compare at most $max vehicles';
  }

  @override
  String get compareRemoved => 'Removed from comparison';

  @override
  String get view => 'View';

  @override
  String get compareAdd => 'Add to comparison';

  @override
  String get compareRemove => 'Remove from comparison';

  @override
  String compareSubtitle(int count, int max) {
    return '$count of $max vehicles';
  }

  @override
  String get onlyDifferences => 'Only differences';

  @override
  String get bestValue => '✓ Best value';

  @override
  String get compareEmpty => 'Add at least 2 vehicles';

  @override
  String get compareSpecs => 'Equipment & data';

  @override
  String get priceAlertTitle => 'Price alert';

  @override
  String get priceAlertExplanation =>
      'We\'ll notify you as soon as the price drops or the vehicle is sold.';

  @override
  String get cancel => 'Cancel';

  @override
  String get continueLabel => 'Continue';

  @override
  String get notificationsDisabled => 'Notifications are turned off';

  @override
  String get openSettings => 'Open settings';

  @override
  String watchlistCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count price alerts',
      one: '1 price alert',
    );
    return '$_temp0';
  }

  @override
  String dropSinceSubscribe(String amount) {
    return '↓ $amount since subscribing';
  }

  @override
  String riseSinceSubscribe(String amount) {
    return '↑ $amount since subscribing';
  }

  @override
  String get unsubscribe => 'Unsubscribe';

  @override
  String get priceAlertEnded => 'Price alert stopped';

  @override
  String get priceAlertActivated => 'Price alert activated';

  @override
  String get undo => 'Undo';

  @override
  String get watchlistEmpty => 'No price alerts yet';

  @override
  String get discoverCars => 'Discover vehicles';

  @override
  String get priceChanged => 'Price changed';

  @override
  String get actionFailed => 'That didn\'t work. Please try again.';

  @override
  String get anyValue => 'All';

  @override
  String get searchMakes => 'Search make';

  @override
  String get searchModels => 'Search model';

  @override
  String get selectMakeFirst => 'Choose a make first';

  @override
  String get apply => 'Apply';

  @override
  String get noOptions => 'No matches';

  @override
  String selectedCount(int count) {
    return '$count selected';
  }

  @override
  String get navSettings => 'Settings';

  @override
  String get welcomeSkip => 'Skip';

  @override
  String get welcomeTitle => 'Your next car. No price surprises.';

  @override
  String get welcomeText =>
      'Find used cars in Germany up to €30,000, keep an eye on price changes and compare your favourites side by side.';

  @override
  String get welcomeSearchTitle => 'Search precisely';

  @override
  String get welcomeSearchText =>
      'Price, mileage and year right on every card – with precise filters.';

  @override
  String get welcomeAlertsTitle => 'Get price alerts';

  @override
  String get welcomeAlertsText =>
      'We\'ll notify you as soon as the price drops or the vehicle is sold.';

  @override
  String get welcomeCompareTitle => 'Compare directly';

  @override
  String get welcomeCompareText =>
      'Up to 4 vehicles side by side with the best values highlighted.';

  @override
  String get welcomeStart => 'Start searching';

  @override
  String get welcomeNoAccount => 'No registration needed';

  @override
  String get promotions => 'Deals and offers';

  @override
  String promotionSource(String title) {
    return 'AutoFinder · $title';
  }

  @override
  String promotionShareText(String title, String link) {
    return '$title on AutoFinder: $link';
  }

  @override
  String get promotionLinkCopied => 'Offer link copied';

  @override
  String get promotionShare => 'Share offer';

  @override
  String get promotionsEmpty => 'No offers right now';

  @override
  String get close => 'Close';

  @override
  String get photoOpen => 'Show photo full screen';

  @override
  String get equipmentExpandAll => 'Open all';

  @override
  String get equipmentCollapseAll => 'Close all';

  @override
  String get equipmentComfort => 'Comfort';

  @override
  String get equipmentMultimedia => 'Multimedia';

  @override
  String get equipmentSafety => 'Safety';

  @override
  String get equipmentTransmission => 'Transmission';

  @override
  String get equipmentEnvironment => 'Environment';

  @override
  String get equipmentExtras => 'Extras';

  @override
  String get equipmentOther => 'Other';

  @override
  String get sellerPrivate => 'Private seller';

  @override
  String get sellerDealer => 'Dealer';

  @override
  String get call => 'Call';

  @override
  String callFailed(String phone) {
    return 'Can\'t make a call. Number: $phone';
  }

  @override
  String get inquire => 'Send inquiry';

  @override
  String get inquiryMessageLabel => 'Message to the seller';

  @override
  String inquiryTemplate(String title) {
    return 'Hello, is the $title still available? When could I come and see it?';
  }

  @override
  String get inquirySend => 'Send';

  @override
  String get inquirySent => 'Inquiry sent to the seller';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsPush => 'Price alerts (push)';

  @override
  String get settingsPushHint => 'When the price drops or the car is sold';

  @override
  String get settingsMinSaving => 'Minimum saving';

  @override
  String get settingsMinSavingAll => 'Report every amount';

  @override
  String settingsMinSavingFrom(String amount) {
    return 'Report from $amount';
  }

  @override
  String get settingsAppearance => 'Language';

  @override
  String get settingsLanguage => 'Language & region';

  @override
  String get settingsLanguageValue => 'English (Germany · EUR)';

  @override
  String get settingsData => 'Data & app';

  @override
  String get settingsClearCompare => 'Clear comparison list';

  @override
  String settingsCompareCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vehicles saved locally',
      one: '1 vehicle saved locally',
      zero: 'No vehicles saved',
    );
    return '$_temp0';
  }

  @override
  String get settingsCompareCleared => 'Comparison list cleared';

  @override
  String get settingsIntro => 'View app introduction';

  @override
  String settingsAppInfo(String version, String id) {
    return 'AutoFinder v$version · Device ID $id';
  }
}
