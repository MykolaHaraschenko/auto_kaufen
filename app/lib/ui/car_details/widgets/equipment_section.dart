import 'package:app/domain/models/equipment.dart';
import 'package:app/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// «Ausstattung & Details»: one expandable card per category, the first
/// one open. Categories without entries are not shown.
class EquipmentSection extends StatefulWidget {
  const EquipmentSection({required this.equipment, super.key});

  /// Not empty, in display order.
  final List<Equipment> equipment;

  @override
  State<EquipmentSection> createState() => _EquipmentSectionState();
}

class _EquipmentSectionState extends State<EquipmentSection> {
  late final Set<EquipmentCategory> _open = {_byCategory.keys.first};

  Map<EquipmentCategory, List<Equipment>> get _byCategory => {
    for (final category in EquipmentCategory.values)
      if (widget.equipment.where((e) => e.category == category).toList()
          case final items when items.isNotEmpty)
        category: items,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final categories = _byCategory;
    final allOpen = categories.keys.every(_open.contains);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        Row(
          children: [
            Expanded(
              child: Wrap(
                spacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    l10n.detailsAndSpecs,
                    style: theme.textTheme.titleMedium,
                  ),
                  _Count(
                    count: widget.equipment.length,
                    background: scheme.primaryContainer,
                    foreground: scheme.onPrimaryContainer,
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: () => setState(
                () => allOpen ? _open.clear() : _open.addAll(categories.keys),
              ),
              child: Text(
                allOpen ? l10n.equipmentCollapseAll : l10n.equipmentExpandAll,
              ),
            ),
          ],
        ),
        for (final MapEntry(key: category, value: items) in categories.entries)
          _CategoryCard(
            category: category,
            items: items,
            isOpen: _open.contains(category),
            onToggle: () => setState(() {
              if (!_open.remove(category)) _open.add(category);
            }),
          ),
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.category,
    required this.items,
    required this.isOpen,
    required this.onToggle,
  });

  final EquipmentCategory category;
  final List<Equipment> items;
  final bool isOpen;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final (icon, label) = switch (category) {
      EquipmentCategory.comfort => (
        Icons.airline_seat_recline_extra_rounded,
        l10n.equipmentComfort,
      ),
      EquipmentCategory.multimedia => (
        Icons.music_note_rounded,
        l10n.equipmentMultimedia,
      ),
      EquipmentCategory.safety => (
        Icons.verified_user_outlined,
        l10n.equipmentSafety,
      ),
      EquipmentCategory.transmission => (
        Icons.settings_rounded,
        l10n.equipmentTransmission,
      ),
      EquipmentCategory.environment => (
        Icons.eco_outlined,
        l10n.equipmentEnvironment,
      ),
      EquipmentCategory.extras => (
        Icons.add_circle_outline_rounded,
        l10n.equipmentExtras,
      ),
      EquipmentCategory.other => (Icons.list_alt_rounded, l10n.equipmentOther),
    };

    // Groups keep the order in which they first appear.
    final groups = <String, List<Equipment>>{};
    for (final e in items) {
      groups.putIfAbsent(e.group, () => []).add(e);
    }

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            button: true,
            expanded: isOpen,
            child: InkWell(
              onTap: onToggle,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  spacing: 8,
                  children: [
                    Icon(icon, size: 20, color: scheme.primary),
                    Expanded(
                      child: Row(
                        spacing: 8,
                        children: [
                          Flexible(
                            child: Text(
                              label,
                              style: theme.textTheme.titleSmall,
                            ),
                          ),
                          _Count(
                            count: items.length,
                            background: scheme.surfaceContainer,
                            foreground: scheme.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ),
                    AnimatedRotation(
                      turns: isOpen ? 0.5 : 0,
                      duration: const Duration(milliseconds: 150),
                      child: Icon(
                        Icons.expand_more_rounded,
                        size: 22,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: !isOpen
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 16,
                      children: [
                        for (final MapEntry(key: name, value: group)
                            in groups.entries)
                          _Group(name: name, items: group),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.name, required this.items});

  final String name;
  final List<Equipment> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        if (name.isNotEmpty)
          Text(
            name,
            style: theme.textTheme.labelMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        Wrap(
          spacing: 4,
          runSpacing: 4,
          children: [
            for (final e in items)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerLow,
                  border: Border.all(color: scheme.outlineVariant),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(e.name, style: theme.textTheme.bodySmall),
              ),
          ],
        ),
      ],
    );
  }
}

class _Count extends StatelessWidget {
  const _Count({
    required this.count,
    required this.background,
    required this.foreground,
  });

  final int count;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(999),
    ),
    child: Text(
      '$count',
      style: Theme.of(context).textTheme.labelSmall
          ?.copyWith(color: foreground),
    ),
  );
}
