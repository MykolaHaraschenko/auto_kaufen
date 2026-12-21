import 'dart:math' as math;

import 'package:app/domain/models/car.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/ui/compare/bloc/compare_rows.dart';
import 'package:app/ui/core/labels.dart';
import 'package:app/ui/core/theme/price_colors.dart';
import 'package:app/ui/core/widgets/car_image.dart';
import 'package:app/utils/formatters.dart';
import 'package:material_ui/material_ui.dart';

/// Table with a pinned first column (row names). The car columns scroll
/// sideways when they do not fit.
///
/// Both halves are separate widgets, so every row has a fixed height that
/// grows with the text scale; that keeps the halves aligned.
class CompareTable extends StatelessWidget {
  const CompareTable({
    required this.cars,
    required this.onlyDifferences,
    required this.onRemove,
    required this.onOpen,
    super.key,
  });

  final List<Car> cars;
  final bool onlyDifferences;
  final ValueChanged<String> onRemove;
  final ValueChanged<String> onOpen;

  static const _minColumnWidth = 156.0;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final scaler = MediaQuery.textScalerOf(context);
    // Icon + «Kilometerstand» on one line.
    final labelWidth = 48 + scaler.scale(104);
    final rows = [
      for (final row in CompareRow.values)
        if (!onlyDifferences || !row.allEqual(cars)) row,
    ];
    // Two text lines + padding; label and value + «✓ Bestwert» both fit.
    final rowHeight = 24 + scaler.scale(20) * 2;

    return LayoutBuilder(
      builder: (context, constraints) {
        final available = constraints.maxWidth - labelWidth;
        // Never narrower: «32.500 km» with «✓ Bestwert» has to fit.
        final columnWidth = math.max(
          _minColumnWidth,
          available / cars.length,
        );
        final photoHeight = (columnWidth - 16) * 3 / 4;
        final headerHeight = photoHeight + 16 + scaler.scale(20) * 2 + 8;

        final labels = Container(
          width: labelWidth,
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLow,
            border: Border(right: BorderSide(color: scheme.outlineVariant)),
          ),
          child: Column(
            children: [
              SizedBox(
                height: headerHeight,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      context.l10n.compareSpecs,
                      style: Theme.of(context).textTheme.labelMedium
                          ?.copyWith(color: scheme.onSurfaceVariant),
                    ),
                  ),
                ),
              ),
              for (final row in rows) _LabelCell(row: row, height: rowHeight),
            ],
          ),
        );

        final columns = Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < cars.length; i++)
              SizedBox(
                width: columnWidth,
                child: Column(
                  children: [
                    _HeaderCell(
                      car: cars[i],
                      height: headerHeight,
                      photoHeight: photoHeight,
                      onRemove: () => onRemove(cars[i].id),
                      onOpen: () => onOpen(cars[i].id),
                    ),
                    for (final row in rows)
                      _ValueCell(
                        row: row,
                        car: cars[i],
                        isBest: row.bestIndexes(cars).contains(i),
                        height: rowHeight,
                      ),
                  ],
                ),
              ),
          ],
        );

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            labels,
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: columns,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _LabelCell extends StatelessWidget {
  const _LabelCell({required this.row, required this.height});

  final CompareRow row;
  final double height;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final (icon, label) = switch (row) {
      CompareRow.price => (Icons.euro_rounded, l10n.price),
      CompareRow.year => (Icons.calendar_today_rounded, l10n.firstRegistration),
      CompareRow.mileage => (Icons.speed_rounded, l10n.mileage),
      CompareRow.fuel => (Icons.local_gas_station_rounded, l10n.fuel),
      CompareRow.transmission => (Icons.settings_rounded, l10n.transmission),
      CompareRow.power => (Icons.bolt_rounded, l10n.power),
      CompareRow.consumption => (Icons.eco_outlined, l10n.consumption),
    };
    return Container(
      height: height,
      padding: const EdgeInsets.only(left: 16, right: 8),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      child: Row(
        spacing: 6,
        children: [
          Icon(icon, size: 18, color: theme.colorScheme.primary),
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderCell extends StatelessWidget {
  const _HeaderCell({
    required this.car,
    required this.height,
    required this.photoHeight,
    required this.onRemove,
    required this.onOpen,
  });

  final Car car;
  final double height;
  final double photoHeight;
  final VoidCallback onRemove;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    return SizedBox(
      height: height,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: photoHeight,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Opacity(
                      opacity: car.isSold ? 0.5 : 1,
                      child: InkWell(
                        onTap: onOpen,
                        child: CarImage(url: car.coverImageUrl),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: PhotoIconButton(
                      icon: Icons.close_rounded,
                      tooltip: l10n.compareRemove,
                      onPressed: onRemove,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              car.isSold ? '${car.title} · ${l10n.sold}' : car.title,
              style: theme.textTheme.titleSmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _ValueCell extends StatelessWidget {
  const _ValueCell({
    required this.row,
    required this.car,
    required this.isBest,
    required this.height,
  });

  final CompareRow row;
  final Car car;
  final bool isBest;
  final double height;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final colors = context.priceColors;
    final consumption = car.consumptionL100km;
    final text = switch (row) {
      CompareRow.price => Formatters.price(car.priceEur),
      CompareRow.year => '${car.firstRegistrationYear}',
      CompareRow.mileage => Formatters.mileage(car.mileageKm),
      CompareRow.fuel => car.fuel.label(l10n),
      CompareRow.transmission => car.transmission.label(l10n),
      CompareRow.power => Formatters.power(car.powerPs),
      CompareRow.consumption =>
        consumption == null
            ? l10n.valueMissing
            : Formatters.consumption(consumption),
    };

    final content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: isBest ? FontWeight.w600 : null,
              color: isBest ? colors.onDropContainer : null,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          if (isBest)
            Text(
              l10n.bestValue,
              style: theme.textTheme.labelSmall?.copyWith(
                color: colors.onDropContainer,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
            ),
        ],
      ),
    );

    return Container(
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      child: isBest
          ? DecoratedBox(
              decoration: BoxDecoration(
                color: colors.dropContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: content,
            )
          : content,
    );
  }
}
