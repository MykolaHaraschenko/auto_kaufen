import 'package:app/domain/models/car.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/utils/formatters.dart';
import 'package:material_ui/material_ui.dart';

/// «Auto anfragen»: message to the seller. [onSend] returns whether it
/// worked; the sheet stays open with the text when it did not.
/// Returns `true` after the message was sent.
Future<bool?> showInquirySheet(
  BuildContext context, {
  required Car car,
  required Future<bool> Function(String message) onSend,
}) => showModalBottomSheet<bool>(
  context: context,
  useRootNavigator: true,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (_) => _InquirySheet(car: car, onSend: onSend),
);

class _InquirySheet extends StatefulWidget {
  const _InquirySheet({required this.car, required this.onSend});

  final Car car;
  final Future<bool> Function(String message) onSend;

  @override
  State<_InquirySheet> createState() => _InquirySheetState();
}

class _InquirySheetState extends State<_InquirySheet> {
  /// Same limit as the API.
  static const _maxLength = 2000;

  TextEditingController? _controller;
  bool _sending = false;
  bool _failed = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _controller ??= TextEditingController(
      text: context.l10n.inquiryTemplate(widget.car.title),
    );
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() {
      _sending = true;
      _failed = false;
    });
    final ok = await widget.onSend(_controller!.text.trim());
    if (!mounted) return;
    if (ok) return Navigator.pop(context, true);
    setState(() {
      _sending = false;
      _failed = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: scheme.outlineVariant),
    );

    return SingleChildScrollView(
      // Above the keyboard.
      padding: EdgeInsets.fromLTRB(
        24,
        24,
        24,
        24 +
            MediaQuery.viewInsetsOf(context).bottom +
            MediaQuery.viewPaddingOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            spacing: 8,
            children: [
              CircleAvatar(
                backgroundColor: scheme.primaryContainer,
                foregroundColor: scheme.onPrimaryContainer,
                child: const Icon(Icons.mail_outline_rounded, size: 20),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.inquire, style: theme.textTheme.titleMedium),
                    Text(
                      '${widget.car.title} · '
                      '${Formatters.price(widget.car.priceEur)}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: l10n.close,
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close_rounded, size: 22),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            enabled: !_sending,
            minLines: 3,
            maxLines: 6,
            maxLength: _maxLength,
            style: theme.textTheme.bodyMedium,
            decoration: InputDecoration(
              labelText: l10n.inquiryMessageLabel,
              errorText: _failed ? l10n.actionFailed : null,
              counterText: '',
              filled: true,
              fillColor: scheme.surfaceContainerLow,
              enabledBorder: border,
              border: border,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(l10n.cancel),
                ),
              ),
              Expanded(
                child: ListenableBuilder(
                  listenable: _controller!,
                  builder: (context, _) => FilledButton(
                    onPressed: _sending || _controller!.text.trim().isEmpty
                        ? null
                        : _send,
                    child: Text(l10n.inquirySend, textAlign: TextAlign.center),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
