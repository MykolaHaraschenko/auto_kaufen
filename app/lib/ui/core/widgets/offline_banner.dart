import 'package:app/l10n/l10n.dart';
import 'package:app/ui/core/bloc/connectivity_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Puts «Keine Internetverbindung» above every page while offline.
/// Used in `MaterialApp.router(builder: …)`.
class OfflineBanner extends StatelessWidget {
  const OfflineBanner({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final online = context.watch<ConnectivityCubit>().state;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    // Same tree shape online and offline: the router's Navigator below
    // must never be re-parented, or the open pages would be lost.
    return Column(
      children: [
        if (online)
          const SizedBox.shrink()
        else
          Material(
            color: scheme.inverseSurface,
            child: SafeArea(
              bottom: false,
              child: Semantics(
                liveRegion: true,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    spacing: 8,
                    children: [
                      Icon(
                        Icons.wifi_off_rounded,
                        size: 18,
                        color: scheme.onInverseSurface,
                      ),
                      Expanded(
                        child: Text(
                          context.l10n.offline,
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: scheme.onInverseSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        // The banner already covers the status bar.
        Expanded(
          child: MediaQuery.removePadding(
            context: context,
            removeTop: !online,
            child: child,
          ),
        ),
      ],
    );
  }
}
