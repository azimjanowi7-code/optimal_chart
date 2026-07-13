import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:optimal_chart/core/theme/app_colors.dart';
import 'package:optimal_chart/features/templates/models/expense_model.dart';
import 'package:optimal_chart/features/templates/presentation/sreens/templates_edit_screen.dart';
import 'package:optimal_chart/features/templates/presentation/sreens/templates_screen.dart';
import 'package:provider/provider.dart';

class TemplatesProvider extends ChangeNotifier {
  List<TemplatesCard> card = [];
  List<ExpenseModel> expenseCard = [];

  String mesta = 'ochuk';
  TextEditingController amountController = TextEditingController();
  DateTime selectedDate = DateTime.now();
  TextEditingController commentController = TextEditingController();

  String formattedDate = DateFormat('dd.MM.yyyy').format(DateTime.now());

  String custom = '';
  String edit = 'ochuk';
  TextEditingController templeteNameController = TextEditingController();
  String add = 'ochuk';

  Future<void> addTemplates(BuildContext context) async {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.divider,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Consumer<TemplatesProvider>(
          builder: (context, provider, _) {
            return Container(
              height: MediaQuery.of(context).size.height / 3,
              padding: EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Add template',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 20.sp,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          custom = '';
                          edit = 'ochuk';
                          templeteNameController.clear();
                          Navigator.pop(context);
                        },
                        child: Card(
                          color: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(50),
                          ),
                          child: Container(
                            margin: EdgeInsets.all(2),
                            child: Icon(
                              Icons.close,
                              color: AppColors.white,
                              size: 24.sp,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  if (edit == 'ochuk')
                    Text(
                      'Select a category',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14.sp,
                      ),
                    ),
                  if (edit == 'ochuk')
                    GestureDetector(
                      onTap: () {
                        custom = 'custom';
                        notifyListeners();
                      },
                      child: Container(
                        width: double.infinity,
                        height: 64.h,
                        margin: EdgeInsets.all(12),
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          color: AppColors.card,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              width: 40.w,
                              height: 40.h,
                              padding: EdgeInsets.all(7),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: custom == 'custom'
                                    ? AppColors.primary
                                    : AppColors.divider,
                              ),
                              child: Image.asset(
                                'assets/images/custom.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(width: 10.w),
                            Text(
                              'Custom template',
                              style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (edit == 'janyk')
                    TextField(
                      controller: templeteNameController,
                      decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide(
                            width: 1,
                            color: AppColors.primary,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide(
                            width: 1,
                            color: AppColors.primary,
                          ),
                        ),
                        hintText: 'Name your template',
                        hintStyle: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                        ),
                        labelText: 'Name',
                        labelStyle: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  if (edit == 'janyk') SizedBox(height: 20.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (edit == 'ochuk')
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            minimumSize: Size(265.w, 54.h),
                          ),
                          onPressed: custom == ''
                              ? null
                              : () {
                                  edit = 'janyk';
                                  notifyListeners();
                                },
                          child: Text(
                            'Select',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 20.sp,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      if (edit == 'janyk')
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            minimumSize: Size(265.w, 54.h),
                          ),
                          onPressed: templeteNameController.text.isEmpty
                              ? null
                              : () {
                                  edit = 'ochuk';
                                  custom = '';
                                  add = 'janyk';
                                  Navigator.pop(context);
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => TemplatesEditScreen(
                                        aty: templeteNameController.text,
                                      ),
                                    ),
                                  );
                                  notifyListeners();
                                },
                          child: Text(
                            'Add',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 20.sp,
                              color: AppColors.white,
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
    notifyListeners();
  }

  void setFormattedDate(String value) {
    formattedDate = value;

    notifyListeners();
  }

  void removeExpense(int index) {
    expenseCard.removeAt(index);
    notifyListeners();
  }

  void addExpense() {
    expenseCard.add(
      ExpenseModel(
        amount: double.tryParse(amountController.text) ?? 0,
        kun: formattedDate,
        comment: commentController.text.isEmpty ? null : commentController.text,
      ),
    );

    amountController.clear();
    commentController.clear();

    notifyListeners();
  }

  void updateExpense(int index) {
    final updated = ExpenseModel(
      kun: formattedDate,
      amount: double.tryParse(amountController.text) ?? 0,
      comment: commentController.text.isEmpty ? null : commentController.text,
    );

    expenseCard[index] = updated;
    notifyListeners();
  }

  TemplatesProvider() {
    cardtar();
    notifyListeners();
  }

  void ochuk() {
    mesta = 'ochuk';
    notifyListeners();
  }

  void janyk() {
    mesta = 'janyk';
    notifyListeners();
  }

  void cardtar() {
    card.add(
      TemplatesCard(
        image: 'assets/images/goals.png',
        money: 340,
        name: 'Food',
        operation: 0,
        limit: 300,
      ),
    );
    card.add(
      TemplatesCard(
        image: 'assets/images/settings.png',
        money: 0,
        name: 'Good',
        operation: 0,
      ),
    );
    notifyListeners();
  }

  void reorder(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) {
      newIndex--;
    }

    final item = card.removeAt(oldIndex);
    card.insert(newIndex, item);

    notifyListeners();
  }
}
