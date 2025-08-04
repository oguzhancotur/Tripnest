import 'package:flutter/material.dart';

class SettingsState {
  final ThemeMode themeMode;
  final Locale locale;
  final String? filterCountry;
  final String? filterRegion;
  final String? filterCategory;
  final DateTimeRange? filterDateRange;

  const SettingsState({
    required this.themeMode,
    required this.locale,
    this.filterCountry,
    this.filterRegion,
    this.filterCategory,
    this.filterDateRange,
  });

  factory SettingsState.initial() {
    return const SettingsState(
      themeMode: ThemeMode.system,
      locale: Locale('de'), // Varsayılan Almanca
    );
  }

  SettingsState copyWith({
    ThemeMode? themeMode,
    Locale? locale,
    String? filterCountry,
    String? filterRegion,
    String? filterCategory,
    DateTimeRange? filterDateRange,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
      filterCountry: filterCountry ?? this.filterCountry,
      filterRegion: filterRegion ?? this.filterRegion,
      filterCategory: filterCategory ?? this.filterCategory,
      filterDateRange: filterDateRange ?? this.filterDateRange,
    );
  }
}
