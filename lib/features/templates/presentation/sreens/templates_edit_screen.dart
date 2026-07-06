import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:optimal_chart/core/theme/app_colors.dart';
import 'package:optimal_chart/features/templates/models/templates.dart';
import 'package:optimal_chart/features/templates/presentation/sreens/add_expense_screen.dart';
import 'package:optimal_chart/features/templates/provider/templates_provider.dart';
import 'package:provider/provider.dart';

class TemplatesEditScreen extends StatefulWidget {
  TemplatesEditScreen({
    super.key,
    required this.aty,
    required this.money,
    this.limit,
    this.addData,
  });
  final String aty;
  final String? addData;
  final int money;
  final int? limit;
  @override
  State<TemplatesEditScreen> createState() => _TemplatesEditScreenState();
}

class _TemplatesEditScreenState extends State<TemplatesEditScreen> {
  double slidersan = 0;
  String limid = 'ochuk';
  TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();

    slidersan = widget.limit?.toDouble() ?? 0;
    controller.text = slidersan.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    final expenseCard = Provider.of<TemplatesProvider>(context);
    final kard = expenseCard.expenseCard;
    return Scaffold(
      appBar: AppBar(
        leading: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(50),
          ),
          child: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              CupertinoIcons.left_chevron,
              color: AppColors.white,
              size: 24.sp,
            ),
          ),
        ),
        title: Text(
          'Plan',
          style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(50),
            ),
            child: IconButton(
              onPressed: null,
              icon: Icon(
                CupertinoIcons.delete,
                color: AppColors.white,
                size: 24.sp,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.aty,
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                ),
              ),
              SizedBox(height: 25.h),
              Text(
                '${widget.addData} 2026',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                'Monthly limit ',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.white,
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        trackHeight: 8,
                        thumbShape: CustomThumbShape(),
                      ),
                      child: Slider(
                        min: 0,
                        max: 1000,
                        divisions: 100,
                        value: slidersan,
                        padding: EdgeInsets.only(right: 15),
                        onChanged: (value) => setState(() {
                          slidersan = value;
                          controller.text = slidersan.toInt().toString();
                          controller.text = value.toStringAsFixed(2);
                        }),
                      ),
                    ),
                  ),
                  Card(
                    margin: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(8),
                    ),
                    color: AppColors.primary,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          limid = 'janyk';
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.zero,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        width: 68.w,
                        height: 37.h,
                        child: limid == 'janyk'
                            ? Stack(
                                children: [
                                  Positioned.fill(
                                    top: 10,
                                    left: 1.4,
                                    child: TextField(
                                      textAlign: TextAlign.center,
                                      cursorColor: Color(0xff3498DF),
                                      cursorWidth: 3,
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: AppColors.white,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      controller: controller,
                                      keyboardType:
                                          TextInputType.numberWithOptions(
                                            decimal: true,
                                          ),
                                      inputFormatters: [LimitFormatter()],
                                      autofocus: true,
                                      decoration: InputDecoration(
                                        prefixText: '\$',
                                        contentPadding: EdgeInsets.zero,
                                        isDense: true,
                                        border: InputBorder.none,
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: AppColors.primary,
                                          ),
                                        ),
                                      ),
                                      onSubmitted: (_) {
                                        limid = 'ochuk';
                                        FocusScope.of(context).unfocus();
                                      },
                                      onChanged: (value) {
                                        final number = double.tryParse(value);

                                        if (number != null) {
                                          setState(() {
                                            slidersan = number;
                                          });
                                        }
                                      },
                                    ),
                                  ),
                                ],
                              )
                            : Center(
                                child: Text(
                                  '\$$slidersan',
                                  style: TextStyle(fontSize: 12.sp),
                                ),
                              ),
                      ),
                    ),
                  ),
                ],
              ),
              Wrap(
                children: [
                  Text(
                    'Select or enter a monthly limit that you would not want to exceed for this category',
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textHint,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15.h),
              Text(
                'Expenses in the current month:',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.white,
                ),
              ),
              Text(
                '\$${widget.money}',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.white,
                ),
              ),
              SizedBox(height: 25.h),
              Text(
                'Expenses',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.white,
                ),
              ),
              SizedBox(height: 15.h),
              if (kard.isEmpty)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Lottie.asset(
                      'assets/animations/open.json',
                      width: 205.w,
                      height: 205.w,
                    ),
                  ],
                ),
              if (kard.isEmpty)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'There are no expenses here yet',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textHint,
                      ),
                    ),
                  ],
                ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${widget.addData} 2026',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14.sp,
                    ),
                  ),
                  ListView.builder(
                    shrinkWrap: true,

                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: kard.length,
                    itemBuilder: (context, index) {
                      final iten = kard[index];
                      return CardExpense(amount: iten.amount, kun: iten.kun);
                    },
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 35),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: EdgeInsets.symmetric(
                          horizontal: 55,
                          vertical: 10,
                        ),
                      ),

                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AddExpenseScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'Add expense',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomThumbShape extends SliderComponentShape {
  const CustomThumbShape();
  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) {
    return Size(40, 40);
  }

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,

    required Animation<double> enableAnimation,

    required bool isDiscrete,

    required TextPainter labelPainter,

    required RenderBox parentBox,

    required SliderThemeData sliderTheme,

    required TextDirection textDirection,

    required double value,

    required double textScaleFactor,

    required Size sizeWithOverflow,
  }) {
    final canvas = context.canvas;
    canvas.drawCircle(center, 14, Paint()..color = AppColors.primary);
    canvas.drawCircle(center, 6, Paint()..color = Colors.white);
  }
}

class LimitFormatter extends TextInputFormatter {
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

    // 999.99 дан ашса жаздырба
    if (value > 999.999) return oldValue;

    return newValue;
  }
}

class CardExpense extends StatelessWidget {
  final double amount;
  final String kun;
  final String? comment;

  const CardExpense({
    super.key,
    required this.amount,
    required this.kun,
    this.comment,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(24),
      ),
      color: AppColors.surface,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        height: 66.h,
        width: double.infinity,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(24)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '\$$amount',
              style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w500),
            ),
            Text(kun, style: TextStyle(color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}
