import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:optimal_chart/core/theme/app_colors.dart';
import 'package:optimal_chart/features/goals/models/goal.dart';
import 'package:optimal_chart/features/goals/screens/goals_screens.dart';
import 'package:optimal_chart/features/templates/presentation/sreens/add_expense_screen.dart';
import 'package:provider/provider.dart';

class GoalsProvider extends ChangeNotifier {
  String _selected = 'active';
  String get selected => _selected;
  TextEditingController refrillController = TextEditingController();
  String addGoalPage = 'ochuk';
  String formattedDate = DateFormat('dd.MM.yyyy').format(DateTime.now());
  List<Goal> goalCard = [];
  DateTime goalSelectedDate = DateTime.now();
  TextEditingController goalNameController = TextEditingController();
  TextEditingController goalAmountController = TextEditingController();
  TextEditingController goalSavedController = TextEditingController();
  Goal? editingGoal;
  int get activeCount => _allGoals.where((goal) => !goal.isCompleted).length;
  int get completedCount => _allGoals.where((goal) => goal.isCompleted).length;
  int get totalGoals => _allGoals.length;
  double get activePersent =>
      totalGoals == 0 ? 0 : activeCount / totalGoals * 100;
  double get completedPercent =>
      totalGoals == 0 ? 0 : completedCount / totalGoals * 100;

  String editGoal = 'ochuk';
  void setGoalSelectedDate(DateTime date) {
    goalSelectedDate = date;
    notifyListeners();
  }

  GoalsProvider() {
    addGoal(
      Goal(
        name: 'iPhone 17',
        srok: '12.10.2028',
        toptoSumma: 280,
        kerekSumaa: 850,
      ),
    );
    addGoal(
      Goal(
        name: 'iPhone 18',
        srok: '12.10.2028',
        toptoSumma: 850,
        kerekSumaa: 850,
      ),
    );
  }

  void updateGoall() {
    if (editingGoal == null) return;
    final amount = double.tryParse(goalAmountController.text);
    final saved = double.tryParse(goalSavedController.text) ?? 0;
    if (goalNameController.text.trim().isEmpty ||
        amount == null ||
        amount <= 0) {
      return;
    }

    final index = _allGoals.indexOf(editingGoal!);
    if (index != -1) {
      _allGoals[index] = Goal(
        name: goalNameController.text.trim(),
        srok: DateFormat('dd.MM.yyyy').format(goalSelectedDate),
        kerekSumaa: amount,
        toptoSumma: saved,
      );
    }

    editingGoal = null;
    editGoal = 'ochuk';
    addGoalPage = 'ochuk';
    goalNameController.clear();
    goalAmountController.clear();
    goalSavedController.clear();
    notifyListeners();
  }

  void addGoall() {
    final amount = double.tryParse(goalAmountController.text);
    if (goalNameController.text.trim().isEmpty ||
        amount == null ||
        amount <= 0) {
      return;
    }
    addGoal(
      Goal(
        name: goalNameController.text.trim(),
        srok: DateFormat('dd.MM.yyyy').format(goalSelectedDate),
        kerekSumaa: amount,
        toptoSumma: 0,
      ),
    );
    goalNameController.clear();
    goalAmountController.clear();
    goalSelectedDate = DateTime.now();
    addGoalPage = 'ochuk';
  }

  void addKoall() {
    addGoalPage = 'janyk';
    notifyListeners();
  }

  set selected(String value) {
    _selected = value;
    notifyListeners();
  }

  final List<Goal> _allGoals = [];

  void addGoal(Goal goal) {
    _allGoals.add(goal);
    notifyListeners();
  }

  List<Goal> get goals {
    if (_selected == 'active') {
      return _allGoals.where((g) => !g.isCompleted).toList();
    } else {
      return _allGoals.where((g) => g.isCompleted).toList();
    }
  }

  void refill(BuildContext context, Goal goal) {
    showCupertinoDialog(
      context: context,
      builder: (context) {
        return CupertinoTheme(
          data: CupertinoThemeData(brightness: Brightness.light),
          child: CupertinoAlertDialog(
            title: Column(
              children: [
                Text(
                  'Replenish the goal',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 17.sp,
                  ),
                ),
                SizedBox(height: 15.h),
              ],
            ),
            content: CupertinoTextField(
              controller: refrillController,
              keyboardType: TextInputType.number,
              placeholder: 'Amount',
              inputFormatters: [LimitFormatter(goal)],
            ),
            actions: [
              CupertinoActionSheetAction(
                onPressed: () => Navigator.pop(context),
                child: Container(
                  height: 44.h,
                  alignment: Alignment.center,
                  child: Text(
                    'Cancel',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              CupertinoActionSheetAction(
                onPressed: () {
                  final amount = double.tryParse(refrillController.text);
                  if (amount != null && amount > 0) {
                    goal.toptoSumma += amount;
                    notifyListeners();
                  }

                  refrillController.clear();
                  Navigator.pop(context);
                  notifyListeners();
                },

                child: Container(
                  height: 44.h,
                  alignment: Alignment.center,
                  child: Text(
                    'Refill',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void deleteGoal(BuildContext context, Goal goal) {
    showCupertinoDialog(
      context: context,
      builder: (context) {
        return CupertinoTheme(
          data: CupertinoThemeData(brightness: Brightness.light),
          child: CupertinoAlertDialog(
            title: Column(
              children: [
                Text(
                  'Delete goal',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 17.sp,
                  ),
                ),
                SizedBox(height: 15.h),
              ],
            ),
            content: Text('Are you sure you want to delete this goal?'),
            actions: [
              CupertinoActionSheetAction(
                onPressed: () => Navigator.pop(context),
                child: Container(
                  height: 44.h,
                  alignment: Alignment.center,
                  child: Text(
                    'Cancel',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w400,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              CupertinoActionSheetAction(
                onPressed: () {
                  _allGoals.remove(goal);
                  notifyListeners();
                  Navigator.pop(context);
                },
                child: Container(
                  height: 44.h,
                  alignment: Alignment.center,
                  child: Text(
                    'Delete',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void pickData(BuildContext contex, Goal goal) {
    showModalBottomSheet(
      context: contex,
      builder: (context) {
        return Consumer<GoalsProvider>(
          builder: (context, provider, _) {
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              height: MediaQuery.of(context).size.height / 2.9,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Goal',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 20.sp,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                          notifyListeners();
                        },
                        child: Container(
                          width: 24.w,
                          height: 24.h,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primary,
                          ),
                          child: Center(child: Icon(Icons.close, size: 20.sp)),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 25.h),
                  Text(
                    goal.name,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 20.sp,
                    ),
                  ),
                  Text(
                    goal.srok,
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 14.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  if (selected == 'active')
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '\$${goal.toptoSumma.toInt()}',
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 36.sp,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              'from',
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            SizedBox(width: 8.w),

                            Text(
                              '\$${goal.kerekSumaa.toInt()}',
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 36.sp,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15.h),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  menu(context, goal);
                                  notifyListeners();
                                },
                                child: Container(
                                  height: 54.h,
                                  width: 54.w,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.card,
                                  ),
                                  child: Icon(Icons.more_vert),
                                ),
                              ),
                              SizedBox(width: 10.w),
                              GestureDetector(
                                onTap: goal.toptoSumma != goal.kerekSumaa
                                    ? () {
                                        refill(context, goal);
                                        notifyListeners();
                                      }
                                    : () {
                                        Navigator.pop(context);
                                        notifyListeners();
                                      },
                                child: Container(
                                  height: 54.h,
                                  width: 277.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(32),
                                    color: goal.toptoSumma != goal.kerekSumaa
                                        ? AppColors.primary
                                        : AppColors.success,
                                  ),
                                  child: Center(
                                    child: Text(
                                      goal.toptoSumma != goal.kerekSumaa
                                          ? 'Refill'
                                          : 'Complete',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 20.sp,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  else
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '\$${goal.kerekSumaa.toInt()}',
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 36.sp,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15.h),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                          child: GestureDetector(
                            onTap: () {
                              _allGoals.remove(goal);
                              notifyListeners();
                              Navigator.pop(context);
                            },
                            child: Container(
                              height: 54.h,
                              width: double.infinity,

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(32),
                                color: AppColors.error,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Delete goal ',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 20.sp,
                                    ),
                                  ),
                                  Icon(CupertinoIcons.delete),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void menu(BuildContext context, Goal goal) {
    showCupertinoModalPopup(
      context: context,
      builder: (sheetContext) => CupertinoTheme(
        data: CupertinoThemeData(brightness: Brightness.light),
        child: CupertinoActionSheet(
          actions: [
            CupertinoActionSheetAction(
              onPressed: () {
                editGoal = 'janyk';
                addGoalPage = 'janyk';
                editingGoal = goal;

                goalNameController.text = goal.name;
                goalAmountController.text = goal.kerekSumaa.toStringAsFixed(0);
                goalSavedController.text = goal.toptoSumma.toStringAsFixed(0);
                goalSelectedDate = DateFormat('dd.MM.yyyy').parse(goal.srok);

                notifyListeners();
                Navigator.pop(sheetContext);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AddExpenseScreen()),
                );
              },
              child: Text('Edit', style: TextStyle(color: AppColors.primary)),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                Navigator.pop(sheetContext);
                deleteGoal(context, goal);
              },
              child: Text('Delete', style: TextStyle(color: AppColors.error)),
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            isDefaultAction: true,
            onPressed: () => Navigator.pop(sheetContext),
            child: Text('Cancel', style: TextStyle(color: AppColors.primary)),
          ),
        ),
      ),
    );
  }
}
