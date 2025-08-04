import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:tripnest/core/theme/app_colors.dart';
import 'package:tripnest/core/theme/app_text_styles.dart';
import 'package:tripnest/features/home/bloc/trip_bloc.dart';
import 'package:tripnest/features/home/bloc/trip_event.dart';
import 'package:tripnest/l10n/app_localizations.dart';
import 'package:tripnest/features/settings/bloc/settings_bloc.dart';
import 'package:tripnest/features/settings/bloc/settings_event.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  String? _selectedCountry;
  String? _selectedRegion;
  String? _selectedCategory;
  DateTimeRange? _selectedDateRange;

  @override
  void initState() {
    super.initState();
    final settingsState = context.read<SettingsBloc>().state;
    _selectedCountry = settingsState.filterCountry;
    _selectedRegion = settingsState.filterRegion;
    _selectedCategory = settingsState.filterCategory;
    _selectedDateRange = settingsState.filterDateRange;
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final tripBloc = context.read<TripBloc>();
    final settingsBloc = context.read<SettingsBloc>();

    // Mevcut tüm seyahatlerden benzersiz filtre seçeneklerini al
    final allTrips = tripBloc.allTrips;
    final countries = allTrips.map((e) => e.country).toSet().toList()..sort();
    final regions = allTrips.map((e) => e.region).toSet().toList()..sort();
    final categories = allTrips.map((e) => e.category).toSet().toList()..sort();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          localizations.filter,
          style: AppTextStyles.headline2.copyWith(color: Theme.of(context).appBarTheme.titleTextStyle?.color),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.clear, color: Theme.of(context).appBarTheme.foregroundColor),
            onPressed: () {
              setState(() {
                _selectedCountry = null;
                _selectedRegion = null;
                _selectedCategory = null;
                _selectedDateRange = null;
              });
              // Filtreleri temizle ve tüm seyahatleri tekrar yükle
              tripBloc.add(LoadTrips());
              settingsBloc.add(ClearFilterPreferences());
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: _selectedCountry,
              hint: Text(
                localizations.country,
                style: AppTextStyles.bodyText1.copyWith(
                  color: Theme.of(context).hintColor,
                ),
              ),
              dropdownColor: Theme.of(context).cardColor, // Dropdown menu background color
              iconEnabledColor: Theme.of(context).iconTheme.color, // Dropdown icon color
              items: countries.map((country) {
                return DropdownMenuItem(
                  value: country,
                  child: Text(
                    country,
                    style: AppTextStyles.bodyText1.copyWith(
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedCountry = value;
                });
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(color: Theme.of(context).colorScheme.primary),
                ),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedRegion,
              hint: Text(
                localizations.region,
                style: AppTextStyles.bodyText1.copyWith(
                  color: Theme.of(context).hintColor,
                ),
              ),
              dropdownColor: Theme.of(context).cardColor, // Dropdown menu background color
              iconEnabledColor: Theme.of(context).iconTheme.color, // Dropdown icon color
              items: regions.map((region) {
                return DropdownMenuItem(
                  value: region,
                  child: Text(
                    region,
                    style: AppTextStyles.bodyText1.copyWith(
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedRegion = value;
                });
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(color: Theme.of(context).colorScheme.primary),
                ),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              hint: Text(
                localizations.category,
                style: AppTextStyles.bodyText1.copyWith(
                  color: Theme.of(context).hintColor,
                ),
              ),
              dropdownColor: Theme.of(context).cardColor, // Dropdown menu background color
              iconEnabledColor: Theme.of(context).iconTheme.color, // Dropdown icon color
              items: categories.map((category) {
                return DropdownMenuItem(
                  value: category,
                  child: Text(
                    category,
                    style: AppTextStyles.bodyText1.copyWith(
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedCategory = value;
                });
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(color: Theme.of(context).colorScheme.primary),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              title: Text(
                _selectedDateRange == null
                    ? localizations.selectDateRange
                    : '${localizations.dateRange}: ${DateFormat('dd.MM.yyyy').format(_selectedDateRange!.start)} - ${DateFormat('dd.MM.yyyy').format(_selectedDateRange!.end)}',
                style: AppTextStyles.bodyText1.copyWith(color: Theme.of(context).textTheme.bodyLarge?.color),
              ),
              trailing: Icon(
                Icons.calendar_today,
                color: Theme.of(context).iconTheme.color,
              ),
              onTap: () async {
                final picked = await showDateRangePicker(
                  context: context,
                  firstDate: DateTime(2024),
                  lastDate: DateTime(2030),
                  initialDateRange: _selectedDateRange,
                  builder: (context, child) {
                    return Theme(
                      data: Theme.of(context).copyWith(
                        colorScheme: ColorScheme.light(
                          primary:
                              Theme.of(context).colorScheme.primary, // header background color
                          onPrimary: Theme.of(context).colorScheme.onPrimary, // header text color
                          onSurface: Theme.of(context).colorScheme.onSurface, // body text color
                        ),
                        textButtonTheme: TextButtonThemeData(
                          style: TextButton.styleFrom(
                            foregroundColor:
                                Theme.of(context).colorScheme.primary, // button text color
                          ),
                        ),
                      ),
                      child: child!,
                    );
                  },
                );
                if (picked != null) {
                  setState(() {
                    _selectedDateRange = picked;
                  });
                }
              },
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                tripBloc.add(
                  ApplyFilter(
                    country: _selectedCountry,
                    region: _selectedRegion,
                    category: _selectedCategory,
                    dateRange: _selectedDateRange,
                  ),
                );
                settingsBloc.add(
                  SaveFilterPreferences(
                    country: _selectedCountry,
                    region: _selectedRegion,
                    category: _selectedCategory,
                    dateRange: _selectedDateRange,
                  ),
                );
                Navigator.of(
                  context,
                ).pop(); // Filtre uygulandıktan sonra geri dön
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12.0),
              ),
              child: Text(
                localizations.applyFilter,
                style: AppTextStyles.buttonTextStyle.copyWith(
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
