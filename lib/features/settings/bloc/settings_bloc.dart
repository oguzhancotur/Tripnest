import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tripnest/features/settings/bloc/settings_event.dart';
import 'package:tripnest/features/settings/bloc/settings_state.dart';
import 'package:tripnest/features/settings/repository/settings_repository.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final SettingsRepository _settingsRepository;

  SettingsBloc(this._settingsRepository) : super(SettingsState.initial()) {
    on<LoadSettings>(_onLoadSettings);
    on<ChangeTheme>(_onChangeTheme);
    on<ChangeLocale>(_onChangeLocale);
    on<SaveFilterPreferences>(_onSaveFilterPreferences);
    on<ClearFilterPreferences>(_onClearFilterPreferences);
  }

  Future<void> _onLoadSettings(LoadSettings event, Emitter<SettingsState> emit) async {
    final themeMode = await _settingsRepository.loadThemeMode();
    final locale = await _settingsRepository.loadLocale();
    final filterPreferences = await _settingsRepository.loadFilterPreferences();

    emit(state.copyWith(
      themeMode: themeMode,
      locale: locale,
      filterCountry: filterPreferences['country'],
      filterRegion: filterPreferences['region'],
      filterCategory: filterPreferences['category'],
      filterDateRange: filterPreferences['dateRange'],
    ));
  }

  Future<void> _onChangeTheme(ChangeTheme event, Emitter<SettingsState> emit) async {
    await _settingsRepository.saveThemeMode(event.themeMode);
    emit(state.copyWith(themeMode: event.themeMode));
  }

  Future<void> _onChangeLocale(ChangeLocale event, Emitter<SettingsState> emit) async {
    await _settingsRepository.saveLocale(event.locale);
    emit(state.copyWith(locale: event.locale));
  }

  Future<void> _onSaveFilterPreferences(SaveFilterPreferences event, Emitter<SettingsState> emit) async {
    await _settingsRepository.saveFilterPreferences(
      country: event.country,
      region: event.region,
      category: event.category,
      dateRange: event.dateRange,
    );
    emit(state.copyWith(
      filterCountry: event.country,
      filterRegion: event.region,
      filterCategory: event.category,
      filterDateRange: event.dateRange,
    ));
  }

  Future<void> _onClearFilterPreferences(ClearFilterPreferences event, Emitter<SettingsState> emit) async {
    await _settingsRepository.clearFilterPreferences();
    emit(state.copyWith(
      filterCountry: null,
      filterRegion: null,
      filterCategory: null,
      filterDateRange: null,
    ));
  }
}
