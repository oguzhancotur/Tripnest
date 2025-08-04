import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:tripnest/core/theme/app_colors.dart';
import 'package:tripnest/core/theme/app_text_styles.dart';
import 'package:tripnest/features/auth/bloc/auth_bloc.dart';
import 'package:tripnest/features/auth/bloc/auth_event.dart';
import 'package:tripnest/features/auth/bloc/auth_state.dart';
import 'package:tripnest/features/profile/bloc/profile_bloc.dart';
import 'package:tripnest/features/profile/bloc/profile_event.dart';
import 'package:tripnest/features/profile/bloc/profile_state.dart';
import 'package:tripnest/features/profile/repository/profile_repository.dart';
import 'package:tripnest/features/settings/bloc/settings_bloc.dart';
import 'package:tripnest/features/settings/bloc/settings_event.dart';
import 'package:tripnest/features/settings/bloc/settings_state.dart';
import 'package:tripnest/l10n/app_localizations.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthBloc>().state;
    String? uid;
    if (authState is Authenticated) {
      uid = authState.user.uid;
    }

    final size = MediaQuery.of(context).size;

    return BlocProvider(
      create: (context) =>
          ProfileBloc(ProfileRepository())..add(LoadUserProfile(uid ?? '')),
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, profileState) {
            final localizations = AppLocalizations.of(context)!;
            if (profileState is ProfileLoading ||
                profileState is ProfileInitial) {
              return const Center(child: CircularProgressIndicator());
            }
            if (profileState is ProfileError) {
              return Center(child: Text(localizations.userNotFound));
            }
            if (profileState is ProfileLoaded) {
              final user = profileState.user;
              final DateFormat dateFormat = DateFormat('d MMMM yyyy');

              return Stack(
                children: [
                  SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.06,
                      vertical: size.height * 0.12,
                    ),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: size.width * 0.18,
                          backgroundImage: user.photoURL != null
                              ? NetworkImage(user.photoURL!)
                              : null,
                          child: user.photoURL == null
                              ? const Icon(Icons.person, size: 50)
                              : null,
                        ),
                        SizedBox(height: size.height * 0.02),
                        Text(
                          user.fullName ?? localizations.nameInfoMissing,
                          style: AppTextStyles.headline1.copyWith(
                            fontSize: size.width * 0.075,
                            color: Theme.of(
                              context,
                            ).textTheme.headlineLarge?.color,
                          ),
                        ),

                        Text(
                          user.email ?? localizations.emailInfoMissing,
                          style: AppTextStyles.bodyText1.copyWith(
                            fontSize: size.width * 0.044,
                            color: Theme.of(context).textTheme.bodyLarge?.color,
                          ),
                        ),
                        SizedBox(height: size.height * 0.05),
                        _infoBox(
                          context,
                          title1: localizations.registrationDate,
                          value1: user.createdAt != null
                              ? dateFormat.format(user.createdAt!.toDate())
                              : localizations.noInfo,
                          title2: localizations.lastLogin,
                          value2: user.lastLogin != null
                              ? dateFormat.format(user.lastLogin!.toDate())
                              : localizations.noInfo,
                          size: size,
                        ),
                        SizedBox(height: size.height * 0.02),
                        _settingsBox(context, localizations, size),
                        SizedBox(height: size.height * 0.04),
                        SizedBox(
                          width: double.infinity,
                          height: size.height * 0.07,
                          child: ElevatedButton(
                            onPressed: () => context.read<AuthBloc>().add(
                              SignOutRequested(),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.logoutButtonColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              localizations.logout,
                              style: AppTextStyles.buttonTextStyle.copyWith(
                                fontSize:
                                    MediaQuery.of(context).size.width * 0.05,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: size.height * 0.1),
                      ],
                    ),
                  ),
                ],
              );
            }
            return Center(child: Text(localizations.unknownError));
          },
        ),
      ),
    );
  }

  Widget _infoBox(
    BuildContext context, {
    required String title1,
    required String value1,
    required String title2,
    required String value2,
    required Size size,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor, // Use theme color
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).shadowColor, // Use theme color
            blurRadius: 2,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          _infoRow(context, title1, value1),
          Divider(
            color: AppColors.searchTextColor,
            height: MediaQuery.of(context).size.height * 0.03,
            thickness: 1.75,
          ),
          _infoRow(context, title2, value2),
        ],
      ),
    );
  }

  Widget _infoRow(BuildContext context, String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppTextStyles.bodyText1.copyWith(
            color: Theme.of(
              context,
            ).textTheme.bodyLarge?.color, // Use theme text color
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: AppTextStyles.bodyText1.copyWith(
            color: Theme.of(
              context,
            ).textTheme.bodyLarge?.color, // Use theme text color
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _settingsBox(
    BuildContext context,
    AppLocalizations localizations,
    Size size,
  ) {
    final settingsState = context.watch<SettingsBloc>().state;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor, // Use theme color
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).shadowColor, // Use theme color
            blurRadius: 2,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                localizations.language,
                style: AppTextStyles.bodyText1.copyWith(
                  color: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.color, // Use theme text color
                ),
              ),
              DropdownButton<Locale>(
                value: settingsState.locale,
                underline: const SizedBox(),
                items: [
                  DropdownMenuItem(
                    value: const Locale('en'),
                    child: Text(
                      localizations.english,
                      style: AppTextStyles.bodyText1.copyWith(
                        color: Theme.of(
                          context,
                        ).textTheme.bodyLarge?.color, // Use theme text color
                      ),
                    ),
                  ),
                  DropdownMenuItem(
                    value: const Locale('de'),
                    child: Text(
                      localizations.german,
                      style: AppTextStyles.bodyText1.copyWith(
                        color: Theme.of(
                          context,
                        ).textTheme.bodyLarge?.color, // Use theme text color
                      ),
                    ),
                  ),
                  DropdownMenuItem(
                    value: const Locale('tr'),
                    child: Text(
                      localizations.turkish,
                      style: AppTextStyles.bodyText1.copyWith(
                        color: Theme.of(
                          context,
                        ).textTheme.bodyLarge?.color, // Use theme text color
                      ),
                    ),
                  ),
                ],
                onChanged: (locale) {
                  if (locale != null) {
                    context.read<SettingsBloc>().add(ChangeLocale(locale));
                  }
                },
              ),
            ],
          ),
          Divider(
            color: AppColors.searchTextColor,
            height: MediaQuery.of(context).size.height * 0.01,
            thickness: 1.75,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                localizations.darkTheme,
                style: AppTextStyles.bodyText1.copyWith(
                  color: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.color, // Use theme text color
                ),
              ),
              Switch(
                value: settingsState.themeMode == ThemeMode.dark,
                onChanged: (value) {
                  context.read<SettingsBloc>().add(
                    ChangeTheme(value ? ThemeMode.dark : ThemeMode.light),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
