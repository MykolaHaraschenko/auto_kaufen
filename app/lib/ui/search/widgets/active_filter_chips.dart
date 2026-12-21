import 'package:app/domain/models/fuel.dart';
import 'package:app/domain/models/search_filter.dart';
import 'package:app/domain/models/transmission.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/ui/search/bloc/search_bloc.dart';
import 'package:app/ui/search/widgets/filter_bounds.dart';
import 'package:app/utils/formatters.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// «Filter · 3» chip that opens the sheet, then quick toggles.
class ActiveFilterChips extends StatelessWidget {
  const ActiveFilterChips({required this.onOpenFilters, super.key});

  final VoidCallback onOpenFilters;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final filter = context.select<SearchBloc, SearchFilter>(
      (b) => b.state.filter,
    );
    final active = filter.activeCount;

    void apply(SearchFilter next) =>
        context.read<SearchBloc>().add(SearchFilterChanged(next));

    const quickMax = FilterBounds.quickPriceMax;
    final hasElectric = filter.fuels.contains(Fuel.electric);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        spacing: 8,
        children: [
          ActionChip(
            avatar: Icon(Icons.tune_rounded, size: 18, color: scheme.onPrimary),
            label: Text(
              active == 0 ? l10n.filters : l10n.filtersActive(active),
            ),
            labelStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: scheme.onPrimary,
                ),
            backgroundColor: scheme.primary,
            side: BorderSide(color: scheme.primary),
            onPressed: onOpenFilters,
          ),
          FilterChip(
            label: Text(l10n.quickPriceMax(Formatters.price(quickMax))),
            selected: filter.priceMaxEur == quickMax,
            onSelected: (on) =>
                apply(filter.copyWith(priceMaxEur: on ? quickMax : null)),
          ),
          FilterChip(
            label: Text(l10n.transmissionAutomatic),
            selected: filter.transmission == Transmission.automatic,
            onSelected: (on) => apply(
              filter.copyWith(transmission: on ? Transmission.automatic : null),
            ),
          ),
          FilterChip(
            label: Text(l10n.fuelElectric),
            selected: hasElectric,
            onSelected: (on) => apply(
              filter.copyWith(
                fuels: on
                    ? {...filter.fuels, Fuel.electric}
                    : {...filter.fuels}.difference({Fuel.electric}),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
