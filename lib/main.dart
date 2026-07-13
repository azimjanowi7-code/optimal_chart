import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:optimal_chart/features/analytics/providers/analytics_provider.dart';
import 'package:optimal_chart/features/goals/provider/goals_provider.dart';
import 'package:optimal_chart/features/templates/provider/templates_provider.dart';
import 'package:provider/provider.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AnalyticsProvider()),
        ChangeNotifierProvider(create: (context) => TemplatesProvider()),
        ChangeNotifierProvider(create: (context) => GoalsProvider()),
      ],
      child: const OptimalChartApp(),
    ),
  );
}

class OptimalChartApp extends StatelessWidget {
  const OptimalChartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'Optimal Chart',
          theme: AppTheme.darkTheme,
          routerConfig: appRouter,
        );
      },
    );
  }
}
