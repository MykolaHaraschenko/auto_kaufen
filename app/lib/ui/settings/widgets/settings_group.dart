import 'package:material_ui/material_ui.dart';

/// Section heading + white card with rows.
class SettingsGroup extends StatelessWidget {
  const SettingsGroup({required this.title, required this.children, super.key});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Align(
      alignment: Alignment.topLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 672),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  title,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              Card(
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    for (final (i, row) in children.indexed) ...[
                      if (i > 0) const Divider(height: 1),
                      row,
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SettingsRow extends StatelessWidget {
  const SettingsRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.trailing,
    this.highlightIcon = false,
    super.key,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  /// `null` greys the row out.
  final VoidCallback? onTap;
  final Widget? trailing;
  final bool highlightIcon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return MergeSemantics(
      child: ListTile(
        enabled: onTap != null,
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Icon(
          icon,
          size: 22,
          color: onTap == null
              ? null
              : highlightIcon
              ? scheme.primary
              : scheme.onSurfaceVariant,
        ),
        title: Text(title),
        titleTextStyle: theme.textTheme.titleSmall?.copyWith(
          color: onTap == null ? theme.disabledColor : scheme.onSurface,
        ),
        subtitle: Text(subtitle),
        subtitleTextStyle: theme.textTheme.bodySmall?.copyWith(
          color: onTap == null ? theme.disabledColor : scheme.onSurfaceVariant,
        ),
        trailing: trailing,
      ),
    );
  }
}
