import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tripnest/core/theme/app_colors.dart';
import 'package:tripnest/core/theme/app_text_styles.dart';
import 'package:tripnest/l10n/app_localizations.dart';

class ScaffoldWithNavBar extends StatelessWidget {
  const ScaffoldWithNavBar({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: SizedBox(
        height: 90, // Yeterli yükseklik veriyoruz ki logo dışarı taşabilsin
        child: Stack(
          alignment: Alignment.topCenter,
          clipBehavior: Clip.none, // dışarı taşmasına izin ver
          children: [
            // Arka plan bar
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 70,
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor, // Use theme color
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(50),
                    topRight: Radius.circular(50),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(context).shadowColor, // Use theme color
                      blurRadius: 10,
                    )
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildNavItem(
                      context,
                      icon: Icons.home,
                      label: localizations.homeTitle,
                      index: 0,
                    ),
                    _buildNavItem(
                      context,
                      icon: Icons.person,
                      label: localizations.profile,
                      index: 1,
                    ),
                  ],
                ),
              ),
            ),

            // Logo (bar'ın üstüne taşan)
            Positioned(
              top: -20,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryGreen,
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(context).shadowColor, // Use theme color
                      blurRadius: 4,
                    )
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/tripnest.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required int index,
  }) {
    final isSelected = navigationShell.currentIndex == index;
    final color = isSelected ? AppColors.primaryGreen : Theme.of(context).iconTheme.color; // Use theme icon color

    return GestureDetector(
      onTap: () {
        navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: color,
            size: MediaQuery.of(context).size.width * 0.08,
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.001),
          Text(
            label,
            style: AppTextStyles.bodyText2.copyWith(
              color: color,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
