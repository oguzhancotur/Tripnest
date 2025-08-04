import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tripnest/core/theme/app_colors.dart';
import 'package:tripnest/core/theme/app_text_styles.dart';
import 'package:tripnest/l10n/app_localizations.dart';
import 'package:tripnest/features/auth/bloc/auth_bloc.dart';
import 'package:tripnest/features/auth/bloc/auth_event.dart';
import 'package:tripnest/features/auth/bloc/auth_state.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fullNameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

    final size = MediaQuery.of(context).size;
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) {
            // Handle authenticated state, e.g., navigate to home
          } else if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(localizations.registrationFailedGeneric)),
            );
          }
        },
        child: Stack(
          children: [
            Image.asset(
              'assets/images/signup.png',
              fit: BoxFit.cover,
              width: size.width,
              height: size.height,
            ),

            Positioned(
              top: size.height * 0.08,
              left: size.width * 0.05,
              right: size.width * 0.08,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    localizations.planToday,
                    style: AppTextStyles.headline1.copyWith(
                      fontSize: size.width * 0.07,
                      color: Theme.of(context).textTheme.headlineLarge?.color,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.primaryGreen,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    child: Text(
                      localizations.travelTomorrow,
                      style: AppTextStyles.headline1.copyWith(
                        fontSize: size.width * 0.07,
                        color: Theme.of(context).textTheme.headlineLarge?.color,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: double.infinity,
                constraints: BoxConstraints(maxHeight: size.height * 0.58),
                padding: EdgeInsets.symmetric(horizontal: size.width * 0.08),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.65),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: size.height * 0.025,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Center(
                          child: Text(
                            localizations.registerTitle,
                            style: AppTextStyles.headline2.copyWith(
                              fontSize: size.width * 0.05,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(height: size.height * 0.02),

                        _buildTextField(
                          context: context,
                          controller: fullNameController,
                          hintText: localizations.fullNameHint,
                          icon: Icons.person,
                        ),
                        SizedBox(height: size.height * 0.015),

                        _buildTextField(
                          context: context,
                          controller: emailController,
                          hintText: localizations.emailAddressHint,
                          icon: Icons.email,
                        ),
                        SizedBox(height: size.height * 0.015),

                        _buildTextField(
                          context: context,
                          controller: passwordController,
                          hintText: localizations.passwordHint,
                          icon: Icons.lock,
                          obscure: true,
                        ),
                        SizedBox(height: size.height * 0.015),

                        _buildTextField(
                          context: context,
                          controller: confirmPasswordController,
                          hintText: localizations.confirmPasswordHint,
                          icon: Icons.lock_reset,
                          obscure: true,
                        ),
                        SizedBox(height: size.height * 0.03),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  localizations.alreadyHaveAccount,
                                  style: AppTextStyles.bodyText2.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    context.go('/login');
                                  },
                                  child: Text(
                                    localizations.loginNow,
                                    style: AppTextStyles.bodyText2.copyWith(
                                      color: AppColors.primaryGreen,
                                      fontWeight: FontWeight.bold,
                                      fontSize: size.width * 0.035,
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
                                    if (passwordController.text !=
                                        confirmPasswordController.text) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            localizations.passwordsDoNotMatch,
                                          ),
                                        ),
                                      );
                                      return;
                                    }
                                    context.read<AuthBloc>().add(
                                      RegisterRequested(
                                        fullNameController.text,
                                        emailController.text,
                                        passwordController.text,
                                      ),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primaryGreen,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    fixedSize: Size(size.width * 0.4, 45),
                                  ),
                                  child: Text(
                                    localizations.register,
                                    style: AppTextStyles.buttonTextStyle
                                        .copyWith(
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
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required BuildContext context,
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool obscure = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      style: AppTextStyles.bodyText1.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
      ), // Apply text style
      decoration: InputDecoration(
        filled: true,
        fillColor: Theme.of(context).colorScheme.onPrimary.withOpacity(0.85),
        hintText: hintText,
        hintStyle: AppTextStyles.bodyText1.copyWith(
          color: AppColors.searchTextColor,
        ), // Apply hint style
        prefixIcon: Icon(
          icon,
          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
        ), // Apply icon color
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.onPrimary,
          ), // Apply border color
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(
            color: AppColors.primaryGreen,
          ), // Apply focused border color
        ),
      ),
    );
  }
}
