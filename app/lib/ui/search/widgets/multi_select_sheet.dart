import 'dart:async';

import 'package:app/l10n/l10n.dart';
import 'package:app/ui/core/widgets/state_views.dart';
import 'package:app/ui/search/bloc/options_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Searchable checkbox list. Returns the new selection, or `null` when
/// closed without «Übernehmen».
///
/// Selected values that are no longer offered (a model of a removed make)
/// are dropped on «Übernehmen».
Future<Set<String>?> showMultiSelectSheet(
  BuildContext context, {
  required String title,
  required String searchHint,
  required Set<String> selected,
  required Future<List<String>> Function() load,
}) =>
    showModalBottomSheet<Set<String>>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => FractionallySizedBox(
        heightFactor: 0.85,
        child: BlocProvider(
          create: (_) {
            final cubit = OptionsCubit(load);
            unawaited(cubit.load());
            return cubit;
          },
          child: _MultiSelect(
            title: title,
            searchHint: searchHint,
            initial: selected,
          ),
        ),
      ),
    );

class _MultiSelect extends StatefulWidget {
  const _MultiSelect({
    required this.title,
    required this.searchHint,
    required this.initial,
  });

  final String title;
  final String searchHint;
  final Set<String> initial;

  @override
  State<_MultiSelect> createState() => _MultiSelectState();
}

class _MultiSelectState extends State<_MultiSelect> {
  late final Set<String> _selected = {...widget.initial};
  String _query = '';

  void _toggle(String value) => setState(() {
        if (!_selected.remove(value)) _selected.add(value);
      });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final state = context.watch<OptionsCubit>().state;
    final q = _query.toLowerCase();
    final visible = [
      for (final o in state.options)
        if (o.toLowerCase().contains(q)) o,
    ];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              TextButton(
                onPressed: _selected.isEmpty
                    ? null
                    : () => setState(_selected.clear),
                child: Text(l10n.reset),
              ),
              Expanded(
                child: Text(
                  widget.title,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium,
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
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: SearchBar(
            hintText: widget.searchHint,
            leading: const Icon(Icons.search_rounded),
            elevation: const WidgetStatePropertyAll(0),
            onChanged: (v) => setState(() => _query = v.trim()),
          ),
        ),
        Expanded(
          child: switch (state.status) {
            OptionsStatus.loading =>
              const Center(child: CircularProgressIndicator()),
            OptionsStatus.failure => StateView(
                icon: Icons.cloud_off_rounded,
                message: l10n.connectionFailed,
                actionLabel: l10n.retry,
                onAction: context.read<OptionsCubit>().load,
              ),
            OptionsStatus.success when visible.isEmpty => StateView(
                icon: Icons.search_off_rounded,
                message: l10n.noOptions,
              ),
            OptionsStatus.success => ListView.builder(
                itemCount: visible.length,
                itemBuilder: (_, i) => CheckboxListTile(
                  title: Text(visible[i]),
                  value: _selected.contains(visible[i]),
                  onChanged: (_) => _toggle(visible[i]),
                ),
              ),
          },
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: state.status != OptionsStatus.success
                    ? null
                    : () => Navigator.pop(
                          context,
                          _selected.intersection(state.options.toSet()),
                        ),
                child: Text(l10n.apply),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
