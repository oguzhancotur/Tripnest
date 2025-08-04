import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart'; // FirebaseAuth için import
import 'package:tripnest/core/theme/app_text_styles.dart';
import 'package:tripnest/features/auth/repository/auth_repository.dart';
import 'package:tripnest/features/auth/repository/user_repository.dart';
import 'package:tripnest/features/settings/bloc/settings_bloc.dart';
import 'package:tripnest/features/settings/bloc/settings_event.dart';
import 'package:tripnest/features/settings/bloc/settings_state.dart';
import 'package:tripnest/features/settings/repository/settings_repository.dart';
import 'package:tripnest/l10n/app_localizations.dart';
import 'package:tripnest/core/router/router.dart';
import 'core/firebase/firebase_config.dart';
import 'features/auth/bloc/auth_bloc.dart';
import 'features/home/bloc/trip_bloc.dart';
import 'features/home/bloc/trip_event.dart';
import 'features/home/repository/trip_repository.dart';
import 'package:tripnest/core/theme/app_theme.dart'; // Import AppTheme

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeFirebase();
  final authRepository = AuthRepository();
  final userRepository = UserRepository();
  final settingsRepository = SettingsRepository();

  runApp(
    MyApp(
      authRepository: authRepository,
      userRepository: userRepository,
      settingsRepository: settingsRepository,
    ),
  );
}

class MyApp extends StatefulWidget {
  final AuthRepository authRepository;
  final UserRepository userRepository;
  final SettingsRepository settingsRepository;

  const MyApp({
    super.key,
    required this.authRepository,
    required this.userRepository,
    required this.settingsRepository,
  });

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final AuthBloc _authBloc;
  late final SettingsBloc _settingsBloc;
  late final AppRouter _appRouter;

  @override
  void initState() {
    super.initState();
    _authBloc = AuthBloc(widget.authRepository, widget.userRepository);
    _settingsBloc = SettingsBloc(widget.settingsRepository)
      ..add(LoadSettings());
    _appRouter = AppRouter(_authBloc);
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _authBloc),
        BlocProvider.value(value: _settingsBloc),
        BlocProvider(
          create: (context) {
            final settingsBloc = context.read<SettingsBloc>();
            final initialFilterState = settingsBloc.state;
            return TripBloc(repository: TripRepository())..add(
              LoadTrips(
                country: initialFilterState.filterCountry,
                region: initialFilterState.filterRegion,
                category: initialFilterState.filterCategory,
                dateRange: initialFilterState.filterDateRange,
              ),
            );
          },
        ),
      ],
      child: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, state) {
          AppTextStyles.initializeTextStyles(
            context,
          ); // Initialize text styles based on current theme
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme, // Use AppTheme.darkTheme
            themeMode: state.themeMode,
            locale: state.locale,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: _appRouter.router,
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _authBloc.close();
    _settingsBloc.close();
    super.dispose();
  }
}
