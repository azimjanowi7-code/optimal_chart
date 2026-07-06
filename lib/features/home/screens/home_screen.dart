import 'package:flutter/material.dart';
import 'package:optimal_chart/core/theme/app_colors.dart';
import 'package:optimal_chart/features/analytics/screens/analytics_screens.dart';
import 'package:optimal_chart/features/goals/screens/goals_screens.dart';
import 'package:optimal_chart/features/settings/prsentation/screens/settings_screens.dart';
import 'package:optimal_chart/features/templates/presentation/sreens/templates_edit_screen.dart';
import 'package:optimal_chart/features/templates/presentation/sreens/templates_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentindex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: [
        TemplatesScreen(),
        GoalsScreens(),
        AnalyticsScreens(),
        SettingsScreens(),
      ][currentindex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.iconInactive,
        currentIndex: currentindex,
        onTap: (index) {
          setState(() {
            currentindex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/images/templates.png',
              color: currentindex == 0 ? AppColors.primary : null,
            ),
            label: 'Templates',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/images/goals.png',
              color: currentindex == 1 ? AppColors.primary : null,
            ),
            label: 'Goals',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/images/analytics.png',
              color: currentindex == 2 ? AppColors.primary : null,
            ),
            label: 'Analytics',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/images/settings.png',
              color: currentindex == 3 ? AppColors.primary : null,
            ),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
