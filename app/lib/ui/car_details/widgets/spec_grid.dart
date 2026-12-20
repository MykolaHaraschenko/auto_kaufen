import 'package:app/domain/models/car.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/ui/core/labels.dart';
import 'package:app/utils/formatters.dart';
import 'package:material_ui/material_ui.dart';

/// 2×3 grid of the key facts. Rows grow with the text (130 % text scale).
class SpecGrid extends StatelessWidget {
  const SpecGrid({required this.car, super.key});

  final Car car;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tiles = [
      (
        icon: Icons.calendar_today_rounded,
        label: l10n.firstRegistration,
        value: '${car.firstRegistrationYear}',
      ),
      (
        icon: Icons.speed_rounded,
        label: l10n.mileage,
        value: Formatters.mileage(car.mileageKm),
      ),
      (
        icon: Icons.local_gas_station_rounded,
        label: l10n.fuel,
        value: car.fuel.label(l10n),
      ),
      (
        icon: Icons.settings_rounded,
        label: l10n.transmission,
        value: car.transmission.label(l10n),
      ),
      (
        icon: Icons.bolt_rounded,
        label: l10n.power,
        value: Formatters.powerWithKw(car.powerPs),
      ),
      (
        icon: Icons.palette_outlined,
        label: l10n.color,
        value: car.color.isEmpty ? l10n.valueMissing : car.color,
      ),
    ];

    return Column(
      spacing: 8,
      children: [
        for (var i = 0; i < tiles.length; i += 2)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 8,
              children: [
                for (final t in tiles.sublist(i, i + 2))
                  Expanded(
                    child: _SpecTile(
                      icon: t.icon,
                      label: t.label,
                      value: t.value,
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _SpecTile extends StatelessWidget {
  const _SpecTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Icon(icon, size: 20, color: scheme.primary),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  Text(value, style: theme.textTheme.titleSmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
