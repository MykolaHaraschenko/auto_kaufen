import 'package:material_ui/material_ui.dart';

/// Icon names the API uses (Material Symbols) → Flutter icons.
IconData promotionIcon(String name) => switch (name) {
  'percent' => Icons.percent_rounded,
  'sell' => Icons.sell_outlined,
  'account_balance' => Icons.account_balance_outlined,
  'ac_unit' => Icons.ac_unit_rounded,
  'verified' => Icons.verified_outlined,
  'bolt' => Icons.bolt_rounded,
  _ => Icons.local_offer_outlined,
};
