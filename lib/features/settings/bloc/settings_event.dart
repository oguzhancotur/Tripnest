import 'package:flutter/material.dart';

abstract class SettingsEvent {}

class LoadSettings extends SettingsEvent {}

class ChangeTheme extends SettingsEvent {
  final ThemeMode themeMode;
  ChangeTheme(this.themeMode);
}

class ChangeLocale extends SettingsEvent {
  final Locale locale;
  ChangeLocale(this.locale);
}

class SaveFilterPreferences extends SettingsEvent {
  final String? country;
  final String? region;
  final String? category;
  final DateTimeRange? dateRange;

  SaveFilterPreferences({
    this.country,
    this.region,
    this.category,
    this.dateRange,
  });
}

class ClearFilterPreferences extends SettingsEvent {}
