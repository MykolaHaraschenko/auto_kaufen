import 'package:app/l10n/l10n.dart';
import 'package:app/routing/routes.dart';
import 'package:app/ui/core/theme/price_colors.dart';
import 'package:app/ui/settings/bloc/settings_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Start screen of the first launch. Can be opened again from the
/// settings («App-Einführung ansehen»).
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _finish(BuildContext context) {
    context.read<SettingsCubit>().welcomeClosed();
    context.canPop() ? context.pop() : context.go(Routes.search);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final colors = context.priceColors;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Row(
                  spacing: 8,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: scheme.primary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.directions_car_outlined,
                        size: 20,
                        color: scheme.onPrimary,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        l10n.appTitle,
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                    TextButton(
                      onPressed: () => _finish(context),
                      child: Text(l10n.welcomeSkip),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: AspectRatio(
                    aspectRatio: 4 / 3,
                    child: Image.asset(
                      'assets/images/welcome.jpg',
                      fit: BoxFit.cover,
                      excludeFromSemantics: true,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(l10n.welcomeTitle, style: theme.textTheme.headlineMedium),
                const SizedBox(height: 4),
                Text(
                  l10n.welcomeText,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 24),
                _Feature(
                  icon: Icons.search_rounded,
                  background: scheme.primaryContainer,
                  foreground: scheme.onPrimaryContainer,
                  title: l10n.welcomeSearchTitle,
                  text: l10n.welcomeSearchText,
                ),
                const SizedBox(height: 8),
                _Feature(
                  icon: Icons.notifications_active_outlined,
                  background: colors.dropContainer,
                  foreground: colors.onDropContainer,
                  title: l10n.welcomeAlertsTitle,
                  text: l10n.welcomeAlertsText,
                ),
                const SizedBox(height: 8),
                _Feature(
                  icon: Icons.compare_arrows_rounded,
                  background: scheme.secondaryContainer,
                  foreground: scheme.onSecondaryContainer,
                  title: l10n.welcomeCompareTitle,
                  text: l10n.welcomeCompareText,
                ),
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: () => _finish(context),
                  iconAlignment: IconAlignment.end,
                  icon: const Icon(Icons.arrow_forward_rounded, size: 20),
                  label: Text(l10n.welcomeStart),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.welcomeNoAccount,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Feature extends StatelessWidget {
  const _Feature({
    required this.icon,
    required this.background,
    required this.foreground,
    required this.title,
    required this.text,
  });

  final IconData icon;
  final Color background;
  final Color foreground;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 16,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 20, color: foreground),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Text(title, style: theme.textTheme.titleSmall),
                  Text(
                    text,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
