import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:optimal_chart/core/theme/app_colors.dart';
import 'package:optimal_chart/features/goals/models/goal.dart';
import 'package:optimal_chart/features/goals/provider/goals_provider.dart';
import 'package:optimal_chart/features/goals/widgets/progress_bar.dart';
import 'package:optimal_chart/features/templates/presentation/sreens/add_expense_screen.dart';
import 'package:provider/provider.dart';

class GoalsScreens extends StatefulWidget {
  const GoalsScreens({super.key});

  @override
  State<GoalsScreens> createState() => _GoalsScreensState();
}

class _GoalsScreensState extends State<GoalsScreens> {
  @override
  Widget build(BuildContext context) {
    final goalsProvider = Provider.of<GoalsProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Goals', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50),
            ),
            color: AppColors.card,
            child: IconButton(
              onPressed: () {
                goalsProvider.addKoall();
                setState(() {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AddExpenseScreen()),
                  );
                });
              },
              icon: Icon(
                CupertinoIcons.add,
                color: AppColors.icon,
                size: 30.sp,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      goalsProvider.selected = 'active';
                    });
                  },
                  child: Container(
                    height: 22.h,
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: goalsProvider.selected == 'active'
                            ? BorderSide(width: 1, color: AppColors.white)
                            : BorderSide.none,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'Active',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          height: -0.6,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      goalsProvider.selected = 'completed';
                    });
                  },
                  child: Container(
                    height: 22.h,

                    decoration: BoxDecoration(
                      border: Border(
                        bottom: goalsProvider.selected == 'completed'
                            ? BorderSide(width: 1, color: AppColors.white)
                            : BorderSide.none,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'Completed',

                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          height: -0.6,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          goalsProvider.goals.isEmpty
              ? Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Lottie.asset('assets/animations/Target.json'),
                      SizedBox(height: 10.h),
                      Text(
                        "You don't have active goals",
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14.sp,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      SizedBox(height: 20.h),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                        ),
                        onPressed: () {
                          goalsProvider.addKoall();
                          setState(() {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => AddExpenseScreen(),
                              ),
                            );
                          });
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(
                            horizontal: 55,
                            vertical: 15,
                          ),
                          child: Text(
                            'Add goal',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16.sp,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : Expanded(
                  child: ListView.builder(
                    itemCount: goalsProvider.goals.length,
                    itemBuilder: (context, index) {
                      final goal = goalsProvider.goals[index];
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            goalsProvider.pickData(context, goal);
                          });
                        },
                        child: GoalsCard(
                          kerekSumaa: goal.kerekSumaa,
                          name: goal.name,
                          srok: goal.srok,
                          toptoSumma: goal.toptoSumma,
                        ),
                      );
                    },
                  ),
                ),
        ],
      ),
    );
  }
}

class GoalsCard extends StatelessWidget {
  String name;
  String srok;
  double? toptoSumma;
  double kerekSumaa;
  GoalsCard({
    super.key,
    required this.kerekSumaa,
    required this.name,
    required this.srok,
    this.toptoSumma,
  });

  @override
  Widget build(BuildContext context) {
    final goalsProvider = Provider.of<GoalsProvider>(context);
    return goalsProvider.selected == 'active'
        ? Card(
            color: AppColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(24.r),
            ),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 11, horizontal: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 20.sp,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    srok,
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$${toptoSumma!.toInt()}',
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 12.sp,
                        ),
                      ),
                      Text(
                        '\$${kerekSumaa.toInt()}',
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                  ProgressBar(kerekSumma: kerekSumaa, toptoSumma: toptoSumma!),
                ],
              ),
            ),
          )
        : Card(
            color: AppColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(24.r),
            ),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 11, horizontal: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 20.sp,
                    ),
                  ),
                  SizedBox(height: 5.h),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        srok,
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 14.sp,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Text(
                        '\$${kerekSumaa.toInt()}',
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 12.sp,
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

class LimitFormatter extends TextInputFormatter {
  final Goal goal;
  LimitFormatter(this.goal);
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;

    // Бош болсо уруксат
    if (text.isEmpty) return newValue;

    // Сан эмес болсо мурункусун калтыр
    final value = double.tryParse(text);
    if (value == null) return oldValue;
    final remaing = goal.kerekSumaa - goal.toptoSumma;
    if (value > remaing) return oldValue;
    if (value > remaing) remaing;

    return newValue;
  }
}
