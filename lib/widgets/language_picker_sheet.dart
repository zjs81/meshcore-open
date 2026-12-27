import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../services/app_settings_service.dart';
import 'mesh_nav_tile.dart';
import 'mesh_ui.dart';

/// App UI languages offered in settings, in display order, each by its own
/// name so people can find theirs whatever language the app is in. Add a
/// locale here (and only here) to make it selectable and labelled.
const List<(String, String)> appLanguages = [
  ('en', 'English'),
  ('fr', 'Français'),
  ('es', 'Español'),
  ('de', 'Deutsch'),
  ('pl', 'Polski'),
  ('sl', 'Slovenščina'),
  ('pt', 'Português (Brasil)'),
  ('pt_PT', 'Português (Portugal)'),
  ('it', 'Italiano'),
  ('zh', '中文'),
  ('sv', 'Svenska'),
  ('nl', 'Nederlands'),
  ('sk', 'Slovenčina'),
  ('cs', 'Čeština'),
  ('bg', 'Български'),
  ('ru', 'Русский'),
  ('uk', 'Українська'),
  ('hu', 'Magyar'),
  ('ja', '日本語'),
  ('ko', '한국어'),
];

/// Own name of [languageCode]; unknown codes and null read as "System
/// default" in the app's language.
String appLanguageLabel(BuildContext context, String? languageCode) {
  for (final (code, name) in appLanguages) {
    if (code == languageCode) return name;
  }
  return context.l10n.appSettings_languageSystem;
}

/// Bottom sheet for choosing the app UI language override.
void showLanguagePickerSheet(
  BuildContext context,
  AppSettingsService settingsService,
) {
  final l10n = context.l10n;
  final current = settingsService.settings.languageOverride;
  showMeshSheet(
    context,
    builder: (ctx) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        BottomSheetHeader(title: l10n.appSettings_language),
        SizedBox(
          // Capped so the sheet still fits short screens and landscape.
          height: math.min(400, MediaQuery.sizeOf(ctx).height * 0.6),
          child: ListView(
            children: [
              for (final code in [null, ...appLanguages.map((l) => l.$1)])
                MeshSheetOption(
                  label: appLanguageLabel(ctx, code),
                  selected: current == code,
                  onTap: () {
                    settingsService.setLanguageOverride(code);
                    Navigator.pop(ctx);
                  },
                ),
              SizedBox(height: MediaQuery.paddingOf(ctx).bottom + 8),
            ],
          ),
        ),
      ],
    ),
  );
}
