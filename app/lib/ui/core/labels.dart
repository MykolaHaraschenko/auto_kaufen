import 'package:app/domain/models/fuel.dart';
import 'package:app/domain/models/sort_order.dart';
import 'package:app/domain/models/transmission.dart';
import 'package:app/l10n/l10n.dart';

extension FuelLabel on Fuel {
  String label(AppLocalizations l10n) => switch (this) {
    Fuel.petrol => l10n.fuelPetrol,
    Fuel.diesel => l10n.fuelDiesel,
    Fuel.electric => l10n.fuelElectric,
    Fuel.hybrid => l10n.fuelHybrid,
  };
}

extension TransmissionLabel on Transmission {
  String label(AppLocalizations l10n) => switch (this) {
    Transmission.manual => l10n.transmissionManual,
    Transmission.automatic => l10n.transmissionAutomatic,
  };
}

extension SortOrderLabel on SortOrder {
  String label(AppLocalizations l10n) => switch (this) {
    SortOrder.newest => l10n.sortNewest,
    SortOrder.priceAsc => l10n.sortPriceAsc,
    SortOrder.priceDesc => l10n.sortPriceDesc,
    SortOrder.mileageAsc => l10n.sortMileageAsc,
  };
}
