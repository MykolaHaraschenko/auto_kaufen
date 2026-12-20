import 'package:app/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Sticky bar: «Vergleichen» and «Preisalarm aktivieren».
class DetailsBottomBar extends StatelessWidget {
  const DetailsBottomBar({
    required this.isInCompare,
    required this.isAlertActive,
    required this.isSold,
    required this.onCompare,
    required this.onAlert,
    super.key,
  });

  final bool isInCompare;
  final bool isAlertActive;
  final bool isSold;
  final VoidCallback onCompare;
  final VoidCallback onAlert;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;

    // A sold car can't get cheaper: the alert can still be switched off,
    // but not on.
    final alertEnabled = !isSold || isAlertActive;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainer,
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Row(
            spacing: 12,
            children: [
              Expanded(
                flex: 2,
                child: OutlinedButton.icon(
                  onPressed: onCompare,
                  icon: Icon(
                    isInCompare
                        ? Icons.check_rounded
                        : Icons.compare_arrows_rounded,
                  ),
                  label: Text(
                    isInCompare ? l10n.inCompare : l10n.compareAction,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: FilledButton.icon(
                  onPressed: alertEnabled ? onAlert : null,
                  icon: Icon(
                    isAlertActive
                        ? Icons.notifications_active_rounded
                        : Icons.notifications_none_rounded,
                  ),
                  label: Text(
                    isAlertActive
                        ? l10n.priceAlertActive
                        : l10n.priceAlertActivate,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
