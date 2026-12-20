import 'package:app/domain/models/sort_order.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/ui/core/labels.dart';
import 'package:app/ui/search/bloc/search_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Button on the right of «128 Fahrzeuge». Shows the current sort.
class SortButton extends StatelessWidget {
  const SortButton({super.key});

  @override
  Widget build(BuildContext context) {
    final sort = context.select<SearchBloc, SortOrder>(
      (b) => b.state.filter.sort,
    );

    return TextButton.icon(
      onPressed: () async {
        final bloc = context.read<SearchBloc>(); // read before the await
        final picked = await showSortSheet(context, sort);
        if (picked != null) bloc.add(SearchSortChanged(picked));
      },
      icon: const Icon(Icons.swap_vert_rounded),
      label: Text(
        sort.label(context.l10n),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

/// Small sheet with the four sort options. Returns the picked one.
Future<SortOrder?> showSortSheet(BuildContext context, SortOrder current) =>
    showModalBottomSheet<SortOrder>(
      context: context,
      useRootNavigator: true,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final order in SortOrder.values)
              ListTile(
                title: Text(order.label(context.l10n)),
                selected: order == current,
                trailing: order == current
                    ? const Icon(Icons.check_rounded)
                    : null,
                onTap: () => Navigator.pop(context, order),
              ),
          ],
        ),
      ),
    );
