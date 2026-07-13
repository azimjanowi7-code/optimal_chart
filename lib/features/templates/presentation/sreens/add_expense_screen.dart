import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:optimal_chart/core/theme/app_colors.dart';
import 'package:optimal_chart/features/goals/provider/goals_provider.dart';
import 'package:optimal_chart/features/templates/models/expense_model.dart';
import 'package:optimal_chart/features/templates/provider/templates_provider.dart';
import 'package:provider/provider.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key, this.expenseIndex, this.existingExpense});

  final int? expenseIndex;
  final ExpenseModel? existingExpense;

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  DateTime selectedDate = DateTime.now();

  bool get isEditing => widget.existingExpense != null;

  late TextEditingController amountController;
  late TextEditingController commentController;
  late String formattedDate;

  late String initialAmount;
  late String initialComment;
  late String initialDate;
  @override
  void initState() {
    super.initState();
    selectedDate = widget.existingExpense != null
        ? DateFormat('dd.MM.yyyy').parse(widget.existingExpense!.kun)
        : DateTime.now();

    formattedDate = DateFormat('dd.MM.yyyy').format(selectedDate);

    amountController = TextEditingController(
      text: widget.existingExpense != null
          ? widget.existingExpense!.amount.toString()
          : '',
    );

    commentController = TextEditingController(
      text: widget.existingExpense?.comment ?? '',
    );

    // Баштапкы маанилерди дароо эле, so'zсол коромжусуз алабыз
    initialAmount = amountController.text;
    initialComment = commentController.text;
    initialDate = formattedDate;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<TemplatesProvider>();

      provider.setFormattedDate(DateFormat('dd.MM.yyyy').format(selectedDate));

      if (widget.existingExpense != null) {
        provider.amountController.text = widget.existingExpense!.amount
            .toString();
        provider.commentController.text = widget.existingExpense!.comment ?? '';
      } else {
        provider.amountController.clear();
        provider.commentController.clear();
      }
      setState(() {
        initialAmount = provider.amountController.text;
        initialComment = provider.commentController.text;
        initialDate = provider.formattedDate;
      });
    });
  }

  @override
  void dispose() {
    amountController.dispose();
    commentController.dispose();
    super.dispose();
  }

  bool get hasChanges {
    return amountController.text != initialAmount ||
        commentController.text != initialComment ||
        formattedDate != initialDate;
  }

  void eskertu() {
    showCupertinoDialog(
      context: context,
      builder: (context) {
        return CupertinoTheme(
          data: CupertinoThemeData(brightness: Brightness.light),
          child: CupertinoAlertDialog(
            title: Text(
              'Leave the page',
              style: TextStyle(
                color: AppColors.surface,
                fontSize: 17.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            content: Text(
              'Are you sure you want to get out? This expense will not be added',
              style: TextStyle(fontSize: 13.sp),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: Text(
                  'Cancel',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  if (isEditing && widget.expenseIndex != null) {
                    context.read<TemplatesProvider>().updateExpense(
                      widget.expenseIndex!,
                    );
                  } else {
                    context.read<TemplatesProvider>().addExpense();
                  }
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: Text(
                  'Leave',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> pickDate(BuildContext context) async {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext builder) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 15),
          height: MediaQuery.of(context).size.height / 3,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      setState(() {
                        Navigator.pop(context);
                      });
                    },
                    child: const Text(
                      'Cancel',
                      style: TextStyle(color: AppColors.primary, fontSize: 17),
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      'Done',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              Container(
                height: 0.5,
                width: double.infinity,
                color: AppColors.divider,
              ),
              Expanded(
                child: CupertinoTheme(
                  data: const CupertinoThemeData(brightness: Brightness.light),
                  child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.date,
                    dateOrder: DatePickerDateOrder.dmy,
                    initialDateTime: selectedDate,
                    minimumYear: 2020,
                    maximumYear: 2026,
                    maximumDate: DateTime.now(),
                    onDateTimeChanged: (DateTime newData) {
                      setState(() {
                        selectedDate = newData;
                      });

                      context.read<TemplatesProvider>().setFormattedDate(
                        DateFormat('dd.MM.yyyy').format(newData),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void eskertuu() {
    showCupertinoDialog(
      context: context,
      builder: (context) {
        return CupertinoTheme(
          data: CupertinoThemeData(brightness: Brightness.light),
          child: CupertinoAlertDialog(
            title: Text(
              'Leave the page',
              style: TextStyle(
                color: AppColors.surface,
                fontSize: 17.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            content: Text(
              'Are you sure you want to get out? This expense will not be added',
              style: TextStyle(fontSize: 13.sp),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: Text(
                  'Cancel',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  context.read<GoalsProvider>().addGoall();
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: Text(
                  'Leave',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void editEskertu() {
    showCupertinoDialog(
      context: context,
      builder: (context) {
        return CupertinoTheme(
          data: CupertinoThemeData(brightness: Brightness.light),
          child: CupertinoAlertDialog(
            title: Text(
              'Exit editing',
              style: TextStyle(
                color: AppColors.surface,
                fontSize: 17.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            content: Text(
              'If you leave this page, changes to the goal will not be saved',
              style: TextStyle(fontSize: 13.sp),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  'Cancel',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: Text(
                  'Exit',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> goalPickDate(BuildContext context) async {
    final goalsProvider = context.read<GoalsProvider>();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final initialGoalDate = goalsProvider.goalSelectedDate.isBefore(today)
        ? today
        : goalsProvider.goalSelectedDate;
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext builder) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 15),
          height: MediaQuery.of(context).size.height / 3,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      setState(() {
                        Navigator.pop(context);
                      });
                    },
                    child: const Text(
                      'Cancel',
                      style: TextStyle(color: AppColors.primary, fontSize: 17),
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      'Done',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              Container(
                height: 0.5,
                width: double.infinity,
                color: AppColors.divider,
              ),
              Expanded(
                child: CupertinoTheme(
                  data: const CupertinoThemeData(brightness: Brightness.light),
                  child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.date,
                    dateOrder: DatePickerDateOrder.dmy,
                    initialDateTime:
                        initialGoalDate, // мурунку: goalSelectedDate
                    minimumDate: today,
                    minimumYear: 2026, // мурунку: DateTime.now()
                    maximumYear: today.year + 15,
                    onDateTimeChanged: (DateTime newData) {
                      goalsProvider.setGoalSelectedDate(newData);
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final templatesProvider = Provider.of<TemplatesProvider>(context);
    final amountController = templatesProvider.amountController;
    final commentController = templatesProvider.commentController;
    final formattedDate = templatesProvider.formattedDate;
    final goalsProvider = Provider.of<GoalsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        leading: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(50),
          ),
          child: IconButton(
            onPressed: () {
              if (goalsProvider.editGoal != 'janyk') {
                if (hasChanges) {
                  eskertu();
                } else {
                  eskertuu();
                }
              } else {
                editEskertu();
              }
            },
            icon: Icon(
              CupertinoIcons.left_chevron,
              color: AppColors.white,
              size: 24.sp,
            ),
          ),
        ),
        title: Text(
          goalsProvider.addGoalPage != 'janyk'
              ? !isEditing
                    ? 'Add expense'
                    : 'Edit expense'
              : goalsProvider.editGoal != 'janyk'
              ? 'Add goal'
              : 'Edit goal',
          style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: goalsProvider.addGoalPage != 'janyk'
          ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 40),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () => pickDate(context),
                    borderRadius: BorderRadius.circular(12),
                    child: InputDecorator(
                      decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 1,
                            color: AppColors.primary,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 2,
                            color: AppColors.card,
                          ),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        labelText: 'Date',
                        labelStyle: TextStyle(color: AppColors.textSecondary),
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        suffixIcon: Icon(
                          Icons.chevron_right,
                          color: AppColors.textSecondary,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide(width: 1),
                        ),
                      ),

                      child: Text(
                        formattedDate,
                        style: TextStyle(color: AppColors.white, fontSize: 16),
                      ),
                    ),
                  ),
                  SizedBox(height: 15.h),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      TextField(
                        autofocus: true,
                        controller: amountController,
                        keyboardType: TextInputType.number,
                        style: TextStyle(color: AppColors.white),
                        onSubmitted: (_) {
                          FocusScope.of(context).unfocus();
                        },
                        decoration: InputDecoration(
                          hintText: 'Enter the amount of the expense',
                          hintStyle: TextStyle(color: AppColors.textSecondary),
                          suffixText: '\$',
                          suffixStyle: TextStyle(color: AppColors.white),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: BorderSide(
                              color: AppColors.surface,
                              width: 1,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              width: 2,
                              color: AppColors.card,
                            ),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: BorderSide(
                              color: AppColors.primary,
                              width: 1,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: -10,
                        left: 15,
                        child: Container(
                          color: Colors.black,
                          padding: EdgeInsets.symmetric(horizontal: 5),
                          child: Text(
                            'Amount',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12.sp,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15.h),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        height: 110.h,
                        child: TextField(
                          expands: true,
                          autofocus: true,
                          textAlign: TextAlign.start,
                          textAlignVertical: TextAlignVertical.top,
                          controller: commentController,
                          style: TextStyle(color: AppColors.white),
                          maxLines: null,
                          minLines: null,
                          decoration: InputDecoration(
                            labelStyle: TextStyle(
                              color: AppColors.textSecondary,
                            ),
                            hintText: 'Text',
                            hintStyle: TextStyle(
                              color: AppColors.textSecondary,
                            ),

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24),
                              borderSide: BorderSide(
                                color: AppColors.surface,
                                width: 1,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                width: 2,
                                color: AppColors.card,
                              ),
                              borderRadius: BorderRadius.circular(24),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24),
                              borderSide: BorderSide(
                                color: AppColors.primary,
                                width: 1,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: -10,
                        left: 15,
                        child: Container(
                          color: Colors.black,
                          padding: EdgeInsets.symmetric(horizontal: 5),
                          child: Text(
                            'Comment',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12.sp,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  ElevatedButton(
                    onPressed: goalsProvider.addGoalPage != 'janyk'
                        ? () {
                            if (isEditing && widget.expenseIndex != null) {
                              templatesProvider.updateExpense(
                                widget.expenseIndex!,
                              );
                            } else {
                              templatesProvider.addExpense();
                            }
                            Navigator.pop(context);
                          }
                        : () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                    ),
                    child: Container(
                      height: 54.w,
                      width: 265.h,
                      child: Center(
                        child: Text(
                          isEditing ? 'Save' : 'Add',
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 40),
              child: goalsProvider.editGoal != 'janyk'
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            TextField(
                              autofocus: true,
                              controller: goalsProvider.goalNameController,
                              keyboardType: TextInputType.number,
                              style: TextStyle(color: AppColors.white),
                              onSubmitted: (_) {
                                FocusScope.of(context).unfocus();
                              },
                              decoration: InputDecoration(
                                hintText: 'Enter the name of the goal',
                                hintStyle: TextStyle(
                                  color: AppColors.textSecondary,
                                ),

                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(24),
                                  borderSide: BorderSide(
                                    color: AppColors.surface,
                                    width: 1,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: AppColors.card,
                                  ),
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(24),
                                  borderSide: BorderSide(
                                    color: AppColors.primary,
                                    width: 1,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: -10,
                              left: 15,
                              child: Container(
                                color: Colors.black,
                                padding: EdgeInsets.symmetric(horizontal: 5),
                                child: Text(
                                  'Name',
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15.h),
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            TextField(
                              autofocus: true,
                              controller: goalsProvider.goalAmountController,
                              keyboardType: TextInputType.number,
                              style: TextStyle(color: AppColors.white),
                              onSubmitted: (_) {
                                FocusScope.of(context).unfocus();
                              },
                              decoration: InputDecoration(
                                hintText: ' Enter the amount needed',
                                hintStyle: TextStyle(
                                  color: AppColors.textSecondary,
                                ),
                                suffixText: '\$',
                                suffixStyle: TextStyle(color: AppColors.white),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(24),
                                  borderSide: BorderSide(
                                    color: AppColors.surface,
                                    width: 1,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: AppColors.card,
                                  ),
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(24),
                                  borderSide: BorderSide(
                                    color: AppColors.primary,
                                    width: 1,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: -10,
                              left: 15,
                              child: Container(
                                color: Colors.black,
                                padding: EdgeInsets.symmetric(horizontal: 5),
                                child: Text(
                                  'Amount',
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15.h),

                        InkWell(
                          onTap: () => goalsProvider.addGoalPage != 'janyk'
                              ? pickDate(context)
                              : goalPickDate(context),
                          borderRadius: BorderRadius.circular(12),
                          child: InputDecorator(
                            decoration: InputDecoration(
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  width: 1,
                                  color: AppColors.primary,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  width: 2,
                                  color: AppColors.card,
                                ),
                                borderRadius: BorderRadius.circular(24),
                              ),
                              labelText: 'Deadline',
                              labelStyle: TextStyle(
                                color: AppColors.textSecondary,
                              ),
                              floatingLabelBehavior:
                                  FloatingLabelBehavior.always,
                              suffixIcon: Icon(
                                Icons.chevron_right,
                                color: AppColors.textSecondary,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(24),
                                borderSide: BorderSide(width: 1),
                              ),
                            ),

                            child: Text(
                              DateFormat(
                                'dd.MM.yyyy',
                              ).format(goalsProvider.goalSelectedDate),
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: 15.h),
                        Spacer(),
                        ListenableBuilder(
                          listenable: Listenable.merge([
                            goalsProvider.goalAmountController,
                            goalsProvider.goalNameController,
                          ]),
                          builder: (context, _) {
                            return ElevatedButton(
                              onPressed:
                                  goalsProvider
                                          .goalNameController
                                          .text
                                          .isNotEmpty &&
                                      goalsProvider
                                          .goalAmountController
                                          .text
                                          .isNotEmpty
                                  ? () {
                                      goalsProvider.addGoall();
                                      Navigator.pop(context);
                                    }
                                  : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                              ),
                              child: Container(
                                height: 54.w,
                                width: 265.h,
                                child: Center(
                                  child: Text(
                                    isEditing ? 'Save' : 'Add',
                                    style: TextStyle(
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.white,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            TextField(
                              autofocus: true,
                              controller: goalsProvider.goalNameController,
                              keyboardType: TextInputType.number,
                              style: TextStyle(color: AppColors.white),
                              onSubmitted: (_) {
                                FocusScope.of(context).unfocus();
                              },
                              decoration: InputDecoration(
                                hintText: 'Enter the name of the goal',
                                hintStyle: TextStyle(
                                  color: AppColors.textSecondary,
                                ),

                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(24),
                                  borderSide: BorderSide(
                                    color: AppColors.surface,
                                    width: 1,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    width: 2,
                                    color: AppColors.card,
                                  ),
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(24),
                                  borderSide: BorderSide(
                                    color: AppColors.primary,
                                    width: 1,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: -10,
                              left: 15,
                              child: Container(
                                color: Colors.black,
                                padding: EdgeInsets.symmetric(horizontal: 5),
                                child: Text(
                                  'Name',
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 15.h),
                        if (goalsProvider.editGoal != 'janyk')
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              TextField(
                                autofocus: true,
                                controller: goalsProvider.goalAmountController,
                                keyboardType: TextInputType.number,
                                style: TextStyle(color: AppColors.white),
                                onSubmitted: (_) {
                                  FocusScope.of(context).unfocus();
                                },
                                decoration: InputDecoration(
                                  hintText: ' Enter the amount needed',
                                  hintStyle: TextStyle(
                                    color: AppColors.textSecondary,
                                  ),
                                  suffixText: '\$',
                                  suffixStyle: TextStyle(
                                    color: AppColors.white,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(24),
                                    borderSide: BorderSide(
                                      color: AppColors.surface,
                                      width: 1,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      width: 2,
                                      color: AppColors.card,
                                    ),
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(24),
                                    borderSide: BorderSide(
                                      color: AppColors.primary,
                                      width: 1,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                top: -10,
                                left: 15,
                                child: Container(
                                  color: Colors.black,
                                  padding: EdgeInsets.symmetric(horizontal: 5),
                                  child: Text(
                                    'Amount',
                                    style: TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        else
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: TextField(
                                      autofocus: true,
                                      controller:
                                          goalsProvider.goalSavedController,
                                      keyboardType: TextInputType.number,
                                      style: TextStyle(color: AppColors.white),
                                      onSubmitted: (_) {
                                        FocusScope.of(context).unfocus();
                                      },
                                      decoration: InputDecoration(
                                        suffixText: '\$',
                                        suffixStyle: TextStyle(
                                          color: AppColors.white,
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            24,
                                          ),
                                          borderSide: BorderSide(
                                            color: AppColors.surface,
                                            width: 1,
                                          ),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            width: 2,
                                            color: AppColors.card,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            24,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            24,
                                          ),
                                          borderSide: BorderSide(
                                            color: AppColors.primary,
                                            width: 1,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10.w),
                                  Expanded(
                                    child: TextField(
                                      autofocus: true,
                                      controller:
                                          goalsProvider.goalAmountController,
                                      keyboardType: TextInputType.number,
                                      style: TextStyle(color: AppColors.white),
                                      onSubmitted: (_) {
                                        FocusScope.of(context).unfocus();
                                      },
                                      decoration: InputDecoration(
                                        suffixText: '\$',
                                        suffixStyle: TextStyle(
                                          color: AppColors.white,
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            24,
                                          ),
                                          borderSide: BorderSide(
                                            color: AppColors.surface,
                                            width: 1,
                                          ),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            width: 2,
                                            color: AppColors.card,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            24,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            24,
                                          ),
                                          borderSide: BorderSide(
                                            color: AppColors.primary,
                                            width: 1,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Positioned(
                                top: -10,
                                left: 15,
                                child: Container(
                                  color: Colors.black,
                                  padding: EdgeInsets.symmetric(horizontal: 5),
                                  child: Text(
                                    'Saved',
                                    style: TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                top: -10,
                                right: 125,
                                child: Container(
                                  color: Colors.black,
                                  padding: EdgeInsets.symmetric(horizontal: 5),
                                  child: Text(
                                    'Need',
                                    style: TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        SizedBox(height: 15.h),

                        InkWell(
                          onTap: () => goalsProvider.addGoalPage != 'janyk'
                              ? pickDate(context)
                              : goalPickDate(context),
                          borderRadius: BorderRadius.circular(12),
                          child: InputDecorator(
                            decoration: InputDecoration(
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  width: 1,
                                  color: AppColors.primary,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  width: 2,
                                  color: AppColors.card,
                                ),
                                borderRadius: BorderRadius.circular(24),
                              ),
                              labelText: 'Deadline',
                              labelStyle: TextStyle(
                                color: AppColors.textSecondary,
                              ),
                              floatingLabelBehavior:
                                  FloatingLabelBehavior.always,
                              suffixIcon: Icon(
                                Icons.chevron_right,
                                color: AppColors.textSecondary,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(24),
                                borderSide: BorderSide(width: 1),
                              ),
                            ),

                            child: Text(
                              DateFormat(
                                'dd.MM.yyyy',
                              ).format(goalsProvider.goalSelectedDate),
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: 15.h),
                        Spacer(),
                        ListenableBuilder(
                          listenable: Listenable.merge([
                            goalsProvider.goalAmountController,
                            goalsProvider.goalNameController,
                          ]),
                          builder: (context, _) {
                            return ElevatedButton(
                              onPressed: () {
                                goalsProvider.updateGoall();

                                Navigator.pop(context);
                              },

                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                              ),
                              child: Container(
                                height: 54.w,
                                width: 265.h,
                                child: Center(
                                  child: Text(
                                    'Save',
                                    style: TextStyle(
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.white,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
            ),
    );
  }
}
