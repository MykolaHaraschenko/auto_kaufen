import 'package:app/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Sticky bar: «Telefonieren» and «Auto anfragen». A `null` callback
/// disables the button (sold car, no phone number).
class DetailsBottomBar extends StatelessWidget {
  const DetailsBottomBar({
    required this.onCall,
    required this.onInquire,
    super.key,
  });

  final VoidCallback? onCall;
  final VoidCallback? onInquire;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    const padding = EdgeInsets.symmetric(horizontal: 8, vertical: 8);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            spacing: 8,
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(padding: padding),
                  onPressed: onCall,
                  icon: const Icon(Icons.call_outlined, size: 20),
                  label: Text(l10n.call, textAlign: TextAlign.center),
                ),
              ),
              Expanded(
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(padding: padding),
                  onPressed: onInquire,
                  icon: const Icon(Icons.mail_outline_rounded, size: 20),
                  label: Text(l10n.inquire, textAlign: TextAlign.center),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
