import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tripnest/core/theme/app_colors.dart';
import 'package:tripnest/core/theme/app_text_styles.dart';
import 'package:tripnest/l10n/app_localizations.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Arka plan görseli
          Image.asset('assets/images/splash.png', fit: BoxFit.cover),

          // Yazılar sol üstte
          Positioned(
            top: height * 0.07, // örneğin 80px => %10
            left: width * 0.04, // örneğin 32px => %8
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  localizations.splashDiscoverYour,
                  style: AppTextStyles.headline1.copyWith(
                    fontSize: width * 0.07,
                    color: Theme.of(context).textTheme.headlineLarge?.color,
                  ),
                ),
                Text(
                  localizations.splashNext,
                  style: AppTextStyles.headline1.copyWith(
                    fontSize: width * 0.08,
                    color: Theme.of(context).textTheme.headlineLarge?.color,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.025,
                    vertical: height * 0.005,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryGreen,
                    borderRadius: BorderRadius.circular(width * 0.015),
                  ),
                  child: Text(
                    localizations.splashAdventure,
                    style: AppTextStyles.headline1.copyWith(
                      fontSize: width * 0.08,
                      color: Theme.of(context).textTheme.headlineLarge?.color,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Buton alt ortada
          Positioned(
            bottom: height * 0.06, // örneğin 50px => %6
            left: 0,
            right: 0,
            child: Center(
              child: SizedBox(
                width: width * 0.7, // örneğin 270px
                height: height * 0.06, // örneğin 55px
                child: ElevatedButton(
                  onPressed: () {
                    context.go('/login');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryGreen,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(width * 0.07),
                    ),
                  ),
                  child: Text(
                    localizations.splashLetsGo,
                    style: AppTextStyles.buttonTextStyle.copyWith(
                      fontSize: width * 0.045,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
