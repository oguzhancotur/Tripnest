import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsRepository {
  static const String _themeKey = 'theme_mode';
  static const String _localeKey = 'locale';
  static const String _filterCountryKey = 'filter_country';
  static const String _filterRegionKey = 'filter_region';
  static const String _filterCategoryKey = 'filter_category';
  static const String _filterStartDateKey = 'filter_start_date';
  static const String _filterEndDateKey = 'filter_end_date';

  Future<void> saveThemeMode(ThemeMode themeMode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, themeMode.name);
  }

  Future<ThemeMode> loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final themeName = prefs.getString(_themeKey) ?? ThemeMode.system.name;
    return ThemeMode.values.firstWhere((e) => e.name == themeName);
  }

  Future<void> saveLocale(Locale locale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localeKey, locale.languageCode);
  }

  Future<Locale> loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString(_localeKey) ?? 'de';
    return Locale(languageCode);
  }

  Future<void> saveFilterPreferences({
    String? country,
    String? region,
    String? category,
    DateTimeRange? dateRange,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    if (country != null) {
      await prefs.setString(_filterCountryKey, country);
    } else {
      await prefs.remove(_filterCountryKey);
    }
    if (region != null) {
      await prefs.setString(_filterRegionKey, region);
    } else {
      await prefs.remove(_filterRegionKey);
    }
    if (category != null) {
      await prefs.setString(_filterCategoryKey, category);
    } else {
      await prefs.remove(_filterCategoryKey);
    }
    if (dateRange != null) {
      await prefs.setString(
        _filterStartDateKey,
        dateRange.start.toIso8601String(),
      );
      await prefs.setString(_filterEndDateKey, dateRange.end.toIso8601String());
    } else {
      await prefs.remove(_filterStartDateKey);
      await prefs.remove(_filterEndDateKey);
    }
  }

  Future<Map<String, dynamic>> loadFilterPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final String? country = prefs.getString(_filterCountryKey);
    final String? region = prefs.getString(_filterRegionKey);
    final String? category = prefs.getString(_filterCategoryKey);
    final String? startDateString = prefs.getString(_filterStartDateKey);
    final String? endDateString = prefs.getString(_filterEndDateKey);

    DateTimeRange? dateRange;
    if (startDateString != null && endDateString != null) {
      dateRange = DateTimeRange(
        start: DateTime.parse(startDateString),
        end: DateTime.parse(endDateString),
      );
    }

    return {
      'country': country,
      'region': region,
      'category': category,
      'dateRange': dateRange,
    };
  }

  Future<void> clearFilterPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_filterCountryKey);
    await prefs.remove(_filterRegionKey);
    await prefs.remove(_filterCategoryKey);
    await prefs.remove(_filterStartDateKey);
    await prefs.remove(_filterEndDateKey);
  }
}
