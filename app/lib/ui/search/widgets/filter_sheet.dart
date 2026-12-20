import 'package:app/config/di.dart';
import 'package:app/domain/models/fuel.dart';
import 'package:app/domain/models/search_filter.dart';
import 'package:app/domain/models/transmission.dart';
import 'package:app/domain/repositories/car_repository.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/ui/core/labels.dart';
import 'package:app/ui/search/bloc/filter_cubit.dart';
import 'package:app/ui/search/widgets/filter_bounds.dart';
import 'package:app/ui/search/widgets/multi_select_sheet.dart';
import 'package:app/utils/formatters.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Opens the filter sheet. Returns the new filter, or `null` if the user
/// closed the sheet without applying.
Future<SearchFilter?> showFilterSheet(
  BuildContext context,
  SearchFilter initial,
) => showModalBottomSheet<SearchFilter>(
  context: context,
  useRootNavigator: true, // covers the bottom navigation too
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (_) => FractionallySizedBox(
    heightFactor: 0.9,
    child: BlocProvider(
      create: (_) => FilterCubit(getIt<CarRepository>(), initial),
      child: const FilterSheet(),
    ),
  ),
);

class FilterSheet extends StatelessWidget {
  const FilterSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<FilterCubit>();
    final state = context.watch<FilterCubit>().state;
    final filter = state.draft;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              TextButton(
                onPressed: filter.activeCount == 0 ? null : cubit.reset,
                child: Text(l10n.reset),
              ),
              Expanded(
                child: Text(
                  l10n.filters,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              IconButton(
                tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close_rounded),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _MakeModelSection(filter: filter),
              _PriceSection(filter: filter),
              _YearSection(filter: filter),
              _MileageSection(filter: filter),
              _Section(
                title: l10n.fuel,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final fuel in Fuel.values)
                      FilterChip(
                        label: Text(fuel.label(l10n)),
                        selected: filter.fuels.contains(fuel),
                        onSelected: (_) => cubit.fuelToggled(fuel),
                      ),
                  ],
                ),
              ),
              _Section(
                title: l10n.transmission,
                child: SegmentedButton<Transmission?>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(
                      value: null,
                      label: Text(l10n.transmissionAll),
                    ),
                    for (final t in Transmission.values)
                      ButtonSegment(value: t, label: Text(t.label(l10n))),
                  ],
                  selected: {filter.transmission},
                  onSelectionChanged: (s) => cubit.transmissionChanged(s.first),
                ),
              ),
            ],
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.pop(context, filter),
                child: Text(switch (state) {
                  FilterState(countFailed: true) => l10n.showResultsUnknown,
                  FilterState(count: final count?) => l10n.showResults(count),
                  _ => l10n.showResultsUnknown,
                }),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// «Marke» and «Modell» rows; each opens a searchable multi-select.
/// «Modell» is enabled once a make is chosen.
class _MakeModelSection extends StatelessWidget {
  const _MakeModelSection({required this.filter});
  final SearchFilter filter;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<FilterCubit>();
    final repository = getIt<CarRepository>();
    final hasMake = filter.makes.isNotEmpty;

    String summary(Set<String> values) =>
        values.isEmpty ? l10n.anyValue : (values.toList()..sort()).join(', ');

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        children: [
          _PickerTile(
            title: l10n.make,
            value: summary(filter.makes),
            onTap: () async {
              final picked = await showMultiSelectSheet(
                context,
                title: l10n.make,
                searchHint: l10n.searchMakes,
                selected: filter.makes,
                load: repository.makes,
              );
              if (picked != null) cubit.makesChanged(picked);
            },
          ),
          _PickerTile(
            title: l10n.model,
            value: hasMake ? summary(filter.models) : l10n.selectMakeFirst,
            onTap: !hasMake
                ? null
                : () async {
                    final picked = await showMultiSelectSheet(
                      context,
                      title: l10n.model,
                      searchHint: l10n.searchModels,
                      selected: filter.models,
                      load: () => repository.models(filter.makes),
                    );
                    if (picked != null) cubit.modelsChanged(picked);
                  },
          ),
        ],
      ),
    );
  }
}

class _PickerTile extends StatelessWidget {
  const _PickerTile({
    required this.title,
    required this.value,
    required this.onTap,
  });

  final String title;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => ListTile(
        contentPadding: EdgeInsets.zero,
        enabled: onTap != null,
        title: Text(title, style: Theme.of(context).textTheme.titleSmall),
        subtitle: Text(value, maxLines: 2, overflow: TextOverflow.ellipsis),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      );
}

class _PriceSection extends StatelessWidget {
  const _PriceSection({required this.filter});
  final SearchFilter filter;

  @override
  Widget build(BuildContext context) {
    final min = filter.priceMinEur ?? FilterBounds.priceMin;
    final max = filter.priceMaxEur ?? FilterBounds.priceMax;
    final range = '${Formatters.price(min)} – ${Formatters.price(max)}';

    return _Section(
      title: context.l10n.price,
      value: range,
      child: RangeSlider(
        values: RangeValues(min.toDouble(), max.toDouble()),
        min: FilterBounds.priceMin.toDouble(),
        max: FilterBounds.priceMax.toDouble(),
        divisions: FilterBounds.priceMax ~/ FilterBounds.priceStep,
        labels: RangeLabels(Formatters.price(min), Formatters.price(max)),
        onChanged: (v) => context.read<FilterCubit>().priceChanged(
          FilterBounds.orNull(v.start, FilterBounds.priceMin),
          FilterBounds.orNull(v.end, FilterBounds.priceMax),
        ),
      ),
    );
  }
}

class _YearSection extends StatelessWidget {
  const _YearSection({required this.filter});
  final SearchFilter filter;

  @override
  Widget build(BuildContext context) {
    final yearMax = FilterBounds.yearMax;
    final from = filter.yearMin ?? FilterBounds.yearMin;
    final to = filter.yearMax ?? yearMax;

    return _Section(
      title: context.l10n.firstRegistration,
      value: '$from – $to',
      child: RangeSlider(
        values: RangeValues(from.toDouble(), to.toDouble()),
        min: FilterBounds.yearMin.toDouble(),
        max: yearMax.toDouble(),
        divisions: yearMax - FilterBounds.yearMin,
        labels: RangeLabels('$from', '$to'),
        onChanged: (v) => context.read<FilterCubit>().yearChanged(
          FilterBounds.orNull(v.start, FilterBounds.yearMin),
          FilterBounds.orNull(v.end, yearMax),
        ),
      ),
    );
  }
}

class _MileageSection extends StatelessWidget {
  const _MileageSection({required this.filter});
  final SearchFilter filter;

  @override
  Widget build(BuildContext context) {
    final max = filter.mileageMaxKm ?? FilterBounds.mileageMax;

    return _Section(
      title: context.l10n.mileage,
      value: '≤ ${Formatters.mileage(max)}',
      child: Slider(
        value: max.toDouble(),
        max: FilterBounds.mileageMax.toDouble(),
        divisions: FilterBounds.mileageMax ~/ FilterBounds.mileageStep,
        label: Formatters.mileage(max),
        onChanged: (v) => context.read<FilterCubit>().mileageMaxChanged(
          FilterBounds.orNull(v, FilterBounds.mileageMax),
        ),
      ),
    );
  }
}

/// Title (+ current value on the right) and the control below it.
class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child, this.value});

  final String title;
  final String? value;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final value = this.value;

    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Row(
            children: [
              Expanded(child: Text(title, style: theme.textTheme.titleSmall)),
              if (value != null)
                Text(
                  value,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
          child,
        ],
      ),
    );
  }
}
