import 'package:material_ui/material_ui.dart';

/// Bottom sheet with one line per option. Returns the picked one.
Future<T?> showChoiceSheet<T>(
  BuildContext context, {
  required String title,
  required T current,
  required Map<T, String> options,
}) => showModalBottomSheet<T>(
  context: context,
  useRootNavigator: true,
  showDragHandle: true,
  isScrollControlled: true,
  builder: (context) => SafeArea(
    child: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(title, style: Theme.of(context).textTheme.titleMedium),
          ),
          for (final MapEntry(key: value, value: label) in options.entries)
            ListTile(
              title: Text(label),
              selected: value == current,
              trailing: value == current
                  ? const Icon(Icons.check_rounded)
                  : null,
              onTap: () => Navigator.pop(context, value),
            ),
        ],
      ),
    ),
  ),
);
