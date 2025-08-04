import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tripnest/core/theme/app_colors.dart';
import 'package:tripnest/core/theme/app_text_styles.dart';
import 'package:tripnest/features/auth/bloc/auth_bloc.dart';
import 'package:tripnest/features/auth/bloc/auth_event.dart';
import 'package:tripnest/features/auth/bloc/auth_state.dart';
import 'package:tripnest/l10n/app_localizations.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final size = MediaQuery.of(context).size;
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) {
            context.go('/home');
          } else if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(localizations.emailLoginFailed)),
            );
          }
        },
        child: Stack(
          children: [
            Image.asset(
              'assets/images/login.jpg',
              fit: BoxFit.cover,
              width: size.width,
              height: size.height,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SafeArea(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.05,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: size.height * 0.02),
                        Text(
                          localizations.welcome,
                          style: AppTextStyles.headline1.copyWith(
                            fontSize: size.width * 0.08,
                            color: Theme.of(
                              context,
                            ).textTheme.headlineLarge?.color,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.primaryGreen,
                            borderRadius: BorderRadius.circular(
                              size.width * 0.015,
                            ),
                          ),
                          padding: EdgeInsets.all(size.width * 0.015),
                          child: Text(
                            localizations.back,
                            style: AppTextStyles.headline2.copyWith(
                              fontSize: size.width * 0.065,
                              color: Theme.of(
                                context,
                              ).textTheme.headlineMedium?.color,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.08),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.65),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(size.width * 0.08),
                      topRight: Radius.circular(size.width * 0.08),
                    ),
                  ),
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: size.height * 0.03,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            localizations.login,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.headline2.copyWith(
                              fontSize: size.width * 0.05,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: size.height * 0.015),
                          TextField(
                            controller: emailController,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Theme.of(
                                context,
                              ).colorScheme.onPrimary,
                              hintText: localizations.enterEmail,
                              hintStyle: AppTextStyles.bodyText1.copyWith(
                                color: AppColors.searchTextColor,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  size.width * 0.07,
                                ),
                              ),
                              prefixIcon: Icon(
                                Icons.email,
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurface.withOpacity(0.7),
                              ),
                            ),
                            style: AppTextStyles.bodyText1.copyWith(
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                          ),
                          SizedBox(height: size.height * 0.015),
                          TextField(
                            controller: passwordController,
                            obscureText: true,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Theme.of(context)
                                  .colorScheme
                                  .onPrimary, // Use onPrimary for text field background
                              hintText: localizations.enterPassword,
                              hintStyle: AppTextStyles.bodyText1.copyWith(
                                color: AppColors.searchTextColor,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  size.width * 0.07,
                                ),
                              ),
                              prefixIcon: Icon(
                                Icons.lock,
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurface.withOpacity(0.7),
                              ),
                            ),
                            style: AppTextStyles.bodyText1.copyWith(
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                          ),
                          SizedBox(height: size.height * 0.02),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: size.width * 0.10,
                                child: Divider(color: Colors.white),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: size.width * 0.03,
                                ),
                                child: Text(
                                  localizations.or,
                                  style: AppTextStyles.bodyText1.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: size.width * 0.10,
                                child: Divider(color: Colors.white),
                              ),
                            ],
                          ),

                          SizedBox(height: size.height * 0.02),

                          ElevatedButton.icon(
                            onPressed: () {
                              context.read<AuthBloc>().add(
                                SignInWithGoogleRequested(),
                              );
                            },
                            icon: Image.asset(
                              'assets/icons/google.png',
                              height: size.width * 0.06,
                            ),
                            label: Text(
                              localizations.loginWithGoogle,
                              style: AppTextStyles.buttonTextStyle.copyWith(
                                fontSize: size.width * 0.04,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Theme.of(context)
                                  .colorScheme
                                  .onPrimary, // Use onPrimary for button background
                              foregroundColor: Theme.of(context)
                                  .colorScheme
                                  .onSurface, // Use onSurface for button text color
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  size.width * 0.07,
                                ),
                              ),
                              fixedSize: Size(
                                size.width * 0.8,
                                size.height * 0.06,
                              ),
                            ),
                          ),
                          SizedBox(height: size.height * 0.025),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    localizations.dontHaveAccount,
                                    style: AppTextStyles.bodyText2.copyWith(
                                      fontSize: size.width * 0.035,
                                      color: Colors.white,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      context.go('/register');
                                    },
                                    child: Text(
                                      localizations.registerNow,
                                      style: AppTextStyles.bodyText2.copyWith(
                                        color: AppColors.primaryGreen,
                                        fontSize: size.width * 0.035,
                                        fontWeight: FontWeight.bold,
                                        decoration: TextDecoration.underline,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              BlocBuilder<AuthBloc, AuthState>(
                                builder: (context, state) {
                                  if (state is AuthLoading) {
                                    return const CircularProgressIndicator();
                                  }
                                  return ElevatedButton(
                                    onPressed: () {
                                      context.read<AuthBloc>().add(
                                        LoginRequested(
                                          emailController.text,
                                          passwordController.text,
                                        ),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.primaryGreen,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          size.width * 0.07,
                                        ),
                                      ),
                                      fixedSize: Size(
                                        size.width * 0.4,
                                        size.height * 0.06,
                                      ),
                                    ),
                                    child: Text(
                                      localizations.login,
                                      style: AppTextStyles.buttonTextStyle
                                          .copyWith(
                                            fontSize: size.width * 0.04,
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
