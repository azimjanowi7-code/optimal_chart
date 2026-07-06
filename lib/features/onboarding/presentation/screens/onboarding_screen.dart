import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:optimal_chart/core/router/app_routes.dart';
import 'package:optimal_chart/features/onboarding/presentation/widgets/onboarding_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 11, 19, 32),
      body: PageView(
        controller: _controller,
        children: [
          OnboardingPage(
            title: 'Ready-Made & Custom \n     Budget Templates',
            image: 'assets/images/splash_logo1.png',
            onContinue: () {
              _controller.nextPage(
                duration: Duration(milliseconds: 200),
                curve: Curves.ease,
              );
            },
            top1: 130.h,
            bottom: 210.h,
            left: 30.w,
            width: 315.w,
            heigth: 337.h,
            size: 32.sp,
          ),
          OnboardingPage(
            title: 'Track Your Money Goals',
            image: 'assets/images/splash_logo2.png',
            onContinue: () {
              _controller.nextPage(
                duration: Duration(milliseconds: 200),
                curve: Curves.ease,
              );
            },
            bottom1: 160.h,
            bottom: 90.h,
            left: 30.w,
            width: 330.w,
            heigth: 620.h,
            size: 24.sp,
            left1: 50.w,
          ),
          OnboardingPage(
            title: 'Analytics & Spending Insights',
            image: 'assets/images/splash_logo3.png',
            image1: 'assets/images/splash_logo4.png',
            onContinue: () {
              context.go(AppRoutes.home);
            },
            bottom1: 160.h,
            bottom: 150.h,
            left: -3.w,
            width: 410.w,
            heigth: 510.h,
            size: 24.w,
            left1: 14.w,
            width1: 210.w,
            heigth1: 210.h,
            top2: 55.h,
          ),
        ],
      ),
    );
  }
}
