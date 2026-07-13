import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:optimal_chart/core/theme/app_colors.dart';
import 'package:optimal_chart/features/goals/provider/goals_provider.dart';
import 'package:provider/provider.dart';

class AnalyticsScreens extends StatelessWidget {
  const AnalyticsScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final goalsProvider = Provider.of<GoalsProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Analytics', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Goal fulfillment',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            SizedBox(height: 5.h),
            SizedBox(
              height: 181,
              width: 181,
              child: PieChart(
                PieChartData(
                  centerSpaceRadius: 55,
                  sectionsSpace: 0,
                  sections: [
                    PieChartSectionData(
                      value: goalsProvider.activeCount.toDouble(),
                      color: AppColors.error,
                      radius: 35,
                      showTitle: false,
                    ),
                    PieChartSectionData(
                      value: goalsProvider.completedCount.toDouble(),
                      color: AppColors.success,
                      radius: 35,
                      showTitle: false,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10.h),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xff1E1E1E),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Completed', style: TextStyle(fontSize: 12.sp)),
                      Text(
                        '${goalsProvider.completedCount.toDouble().toInt()}',
                        style: TextStyle(fontSize: 12.sp),
                      ),
                      Container(
                        width: 48.w,
                        height: 25.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(40),
                          color: AppColors.success,
                        ),
                        child: Center(
                          child: Text(
                            '${goalsProvider.completedPercent.toStringAsFixed(1)}%',
                            style: TextStyle(fontSize: 12.sp),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Divider(color: Colors.white12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      Text('Active', style: TextStyle(fontSize: 12.sp)),
                      Text(
                        '         ${goalsProvider.activeCount.toDouble().toInt()}',
                        style: TextStyle(fontSize: 12.sp),
                      ),
                      Container(
                        width: 48.w,
                        height: 25.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(40),
                          color: AppColors.error,
                        ),
                        child: Center(
                          child: Text(
                            '${goalsProvider.activePersent.toStringAsFixed(1)}%',
                            style: TextStyle(fontSize: 12.sp),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
