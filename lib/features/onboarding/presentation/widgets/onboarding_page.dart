import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:optimal_chart/core/theme/app_colors.dart';

class OnboardingPage extends StatelessWidget {
  final String title;
  final String image;
  final String? image1;
  final double? bottom;
  final double? right;
  final double? left;
  final double? top;
  final double? bottom1;
  final double? right1;
  final double? left1;
  final double? top1;
  final VoidCallback onContinue;
  final double width;
  final double heigth;
  final double size;
  final double? width1;
  final double? heigth1;
  final double? top2;

  const OnboardingPage({
    super.key,
    required this.title,
    required this.image,
    this.bottom,
    this.image1,
    this.left,
    this.right,
    this.top,
    required this.onContinue,
    this.bottom1,
    this.left1,
    this.right1,
    this.top1,
    required this.heigth,
    required this.size,
    required this.width,
    this.heigth1,
    this.width1,
    this.top2,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            bottom: bottom,
            left: left,
            width: width,
            height: heigth,
            child: Image.asset(image),
          ),
          if (image1 != null)
            Positioned(
              top: top2?.h,
              right: 100.w,
              width: width1?.w,
              height: heigth1?.h,
              child: Image.asset(image1!),
            ),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                width: double.infinity,
                height: 400.h,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    end: Alignment.topCenter,
                    begin: Alignment.bottomCenter,
                    colors: [AppColors.background, Colors.transparent],
                  ),
                ),
              ),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                width: double.infinity,
                height: 400.h,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    end: Alignment.topCenter,
                    begin: Alignment.bottomCenter,
                    colors: [AppColors.background, Colors.transparent],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 50.h,
            right: 30.w,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                minimumSize: Size(343.w, 54.w),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(32.r),
                ),
              ),
              onPressed: onContinue,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Continue',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 20.w,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Icon(
                    CupertinoIcons.arrow_right,
                    color: AppColors.icon,
                    size: 22.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: top1?.h,
            bottom: bottom1?.h,
            left: left1?.w,
            child: Text(
              title,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: size.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
