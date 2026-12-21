import 'dart:async';

import 'package:app/config/app_info.dart';
import 'package:app/domain/models/app_settings.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/routing/routes.dart';
import 'package:app/ui/compare/bloc/compare_cubit.dart';
import 'package:app/ui/core/widgets/screen_header.dart';
import 'package:app/ui/settings/bloc/settings_cubit.dart';
import 'package:app/ui/settings/widgets/choice_sheet.dart';
import 'package:app/ui/settings/widgets/settings_group.dart';
import 'package:app/ui/watchlist/bloc/watchlist_cubit.dart';
import 'package:app/utils/formatters.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// «Einstellungen» tab. The mockup's «Design (Hell / Dunkel)» row is left
/// out: the app has one fixed palette.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  /// Switching on also asks for the system permission.
  void _pushChanged(BuildContext context, {required bool enabled}) {
    context.read<SettingsCubit>().pushChanged(enabled: enabled);
    if (enabled) {
      unawaited(context.read<WatchlistCubit>().enableNotifications());
    }
  }

  Future<void> _pickMinSaving(BuildContext context, int current) async {
    final l10n = context.l10n;
    final cubit = context.read<SettingsCubit>();
    final picked = await showChoiceSheet(
      context,
      title: l10n.settingsMinSaving,
      current: current,
      options: {
        for (final eur in AppSettings.minSavingOptions)
          eur: _minSavingLabel(l10n, eur),
      },
    );
    if (picked != null) cubit.minSavingChanged(picked);
  }

  Future<void> _pickLanguage(BuildContext context) async {
    final cubit = context.read<SettingsCubit>();
    final picked = await showChoiceSheet(
      context,
      title: context.l10n.settingsLanguage,
      current: Localizations.localeOf(context).languageCode,
      // Every language in its own words, so it can always be found.
      options: const {'de': 'Deutsch', 'en': 'English'},
    );
    if (picked != null) cubit.languageChanged(picked);
  }

  void _clearCompare(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<CompareCubit>();
    final removed = cubit.clear();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.settingsCompareCleared),
          action: SnackBarAction(
            label: l10n.undo,
            onPressed: () => removed.forEach(cubit.add),
          ),
        ),
      );
  }

  static String _minSavingLabel(AppLocalizations l10n, int eur) => eur == 0
      ? l10n.settingsMinSavingAll
      : l10n.settingsMinSavingFrom(Formatters.price(eur));

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final settings = context.watch<SettingsCubit>().state;
    final pushOn =
        settings.pushEnabled &&
        context.select<WatchlistCubit, bool>((c) => c.state.permissionGranted);
    final compareCount = context.select<CompareCubit, int>(
      (c) => c.state.count,
    );

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            ScreenHeader(title: l10n.navSettings),
            SettingsGroup(
              title: l10n.settingsNotifications,
              children: [
                SettingsRow(
                  icon: Icons.notifications_active_outlined,
                  highlightIcon: true,
                  title: l10n.settingsPush,
                  subtitle: l10n.settingsPushHint,
                  onTap: () => _pushChanged(context, enabled: !pushOn),
                  trailing: Switch(
                    value: pushOn,
                    onChanged: (v) => _pushChanged(context, enabled: v),
                  ),
                ),
                SettingsRow(
                  icon: Icons.trending_down_rounded,
                  title: l10n.settingsMinSaving,
                  subtitle: _minSavingLabel(l10n, settings.minSavingEur),
                  onTap: () => _pickMinSaving(context, settings.minSavingEur),
                  trailing: const Icon(Icons.chevron_right_rounded, size: 20),
                ),
              ],
            ),
            SettingsGroup(
              title: l10n.settingsAppearance,
              children: [
                SettingsRow(
                  icon: Icons.language_rounded,
                  title: l10n.settingsLanguage,
                  subtitle: l10n.settingsLanguageValue,
                  onTap: () => _pickLanguage(context),
                  trailing: const Icon(Icons.chevron_right_rounded, size: 20),
                ),
              ],
            ),
            SettingsGroup(
              title: l10n.settingsData,
              children: [
                SettingsRow(
                  icon: Icons.delete_sweep_outlined,
                  title: l10n.settingsClearCompare,
                  subtitle: l10n.settingsCompareCount(compareCount),
                  onTap: compareCount == 0
                      ? null
                      : () => _clearCompare(context),
                ),
                SettingsRow(
                  icon: Icons.info_outline_rounded,
                  title: l10n.settingsIntro,
                  subtitle: l10n.settingsAppInfo(
                    context.read<AppInfo>().version,
                    settings.deviceId,
                  ),
                  onTap: () => unawaited(context.push(Routes.welcome)),
                  trailing: const Icon(Icons.chevron_right_rounded, size: 20),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
