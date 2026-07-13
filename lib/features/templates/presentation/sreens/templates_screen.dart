import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:optimal_chart/core/theme/app_colors.dart';
import 'package:optimal_chart/features/templates/models/templates.dart';
import 'package:optimal_chart/features/templates/presentation/sreens/templates_edit_screen.dart';
import 'package:optimal_chart/features/templates/provider/templates_provider.dart';
import 'package:provider/provider.dart';

class TemplatesScreen extends StatefulWidget {
  const TemplatesScreen({super.key});

  @override
  State<TemplatesScreen> createState() => _TemplatesScreenState();
}

class _TemplatesScreenState extends State<TemplatesScreen> {
  String addata = DateFormat('MMMM').format(DateTime.now());

  @override
  Widget build(BuildContext context) {
    final templatesProvider = Provider.of<TemplatesProvider>(context);
    final card = templatesProvider.card;
    String mesta = templatesProvider.mesta;
    final addTemplates = templatesProvider.addTemplates;
    return Scaffold(
      appBar: AppBar(
        leading: card.length <= 1 || mesta == 'janyk'
            ? null
            : Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
                color: AppColors.card,
                child: IconButton(
                  onPressed: () {
                    templatesProvider.janyk();
                  },
                  icon: Icon(
                    CupertinoIcons.list_bullet,
                    color: AppColors.icon,
                    size: 28.sp,
                  ),
                ),
              ),
        title: Text(
          'Plan Templates',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          if (mesta == 'ochuk')
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
              ),
              color: AppColors.card,
              child: IconButton(
                onPressed: () {
                  setState(() {
                    addTemplates(context);
                  });
                },
                icon: Icon(
                  CupertinoIcons.add,
                  color: AppColors.icon,
                  size: 30.sp,
                ),
              ),
            )
          else
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
              ),
              color: AppColors.card,
              child: IconButton(
                onPressed: () {
                  templatesProvider.ochuk();
                },
                icon: Icon(Icons.close, color: AppColors.icon, size: 30.sp),
              ),
            ),
        ],
      ),
      body: card.isEmpty
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset('assets/animations/anime.json'),
                Text(
                  'Add an expense template',
                  style: TextStyle(color: AppColors.textHint, fontSize: 14.sp),
                ),
                SizedBox(height: 20.h),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    disabledBackgroundColor: AppColors.primary,
                  ),
                  onPressed: () {
                    setState(() {
                      addTemplates(context);
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 13,
                    ),
                    child: Text(
                      'Add template ',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            )
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$addata 2026',
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Spending in the current month',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    if (mesta == 'ochuk')
                      ListView.builder(
                        shrinkWrap: true,
                        itemCount: card.length,
                        itemBuilder: (context, index) {
                          final item = card[index];
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => TemplatesEditScreen(
                                      aty: item.name,
                                      money: item.money,
                                      limit: item.limit,
                                      addData: addata,
                                    ),
                                  ),
                                );
                              });
                            },
                            child: TemplatesCard(
                              image: item.image,
                              money: item.money,
                              name: item.name,
                              operation: item.operation,
                              limit: item.limit,
                            ),
                          );
                        },
                      )
                    else
                      Expanded(
                        child: ReorderableListView.builder(
                          itemCount: card.length,
                          onReorder: templatesProvider.reorder,
                          itemBuilder: (context, index) {
                            final item = card[index];
                            return Container(
                              key: ValueKey(item.key),
                              child: TemplatesCard(
                                key: ValueKey(item.key),
                                image: item.image,
                                money: item.money,
                                name: item.name,
                                operation: item.operation,
                                limit: item.limit,
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            ),
    );
  }
}

class TemplatesCard extends StatelessWidget {
  final String name;
  final String? image;
  final int money;
  final int? operation;
  final int? limit;
  const TemplatesCard({
    super.key,
    this.image,
    required this.money,
    required this.name,
    this.operation,
    this.limit,
  });

  factory TemplatesCard.fromTemplates(Templates templates) {
    return TemplatesCard(
      image: templates.image,
      money: templates.money,
      name: templates.name,
      operation: templates.operation,
    );
  }

  Templates toTemplates() {
    return Templates(
      name: name,
      image: image!,
      money: money,
      operation: operation!,
      limit: limit,
    );
  }

  @override
  Widget build(BuildContext context) {
    final templatesProvider = Provider.of<TemplatesProvider>(context);
    return Card(
      color: AppColors.card,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Container(
        padding: templatesProvider.mesta == 'ochuk'
            ? EdgeInsets.all(12)
            : EdgeInsets.symmetric(horizontal: 10),
        width: double.infinity,
        height: templatesProvider.mesta == 'ochuk' ? 130.h : 64.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: AppColors.surface,
        ),
        child: templatesProvider.mesta == 'ochuk'
            ? Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        name,
                        style: TextStyle(
                          fontSize: 20.sp,
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.card,
                        ),
                        child: image != null && image!.isNotEmpty
                            ? Image.asset(image!)
                            : Icon(
                                CupertinoIcons.money_dollar,
                                color: AppColors.icon,
                              ),
                      ),
                    ],
                  ),
                  Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      if (limit != null)
                        Text(
                          '\$$limit',
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.white,
                          ),
                        ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Spent: ',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: AppColors.textHint,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            '\$$money',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: limit == null
                                  ? AppColors.white
                                  : money <= limit!
                                  ? AppColors.success
                                  : AppColors.error,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            'Operations: ',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: AppColors.textHint,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            operation != null ? '$operation' : '0',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.card,
                    ),
                    child: image != null && image!.isNotEmpty
                        ? Image.asset(image!)
                        : Icon(
                            CupertinoIcons.money_dollar,
                            color: AppColors.icon,
                          ),
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 20.sp,
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: null,
                    icon: Icon(
                      CupertinoIcons.bars,
                      size: 32,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
