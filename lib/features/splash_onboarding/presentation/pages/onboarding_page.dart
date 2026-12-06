import 'package:car_store_app/core/constants/my_color.dart';
import 'package:car_store_app/core/route/app_route.dart';
import 'package:car_store_app/core/widgets/main_button.dart';
import 'package:car_store_app/features/splash_onboarding/presentation/widgets/onboarding_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<OnboardingContent> _slides = const [
    OnboardingContent(
      title: 'Explore Luxury Supercars',
      description: 'Discover and browse the world\'s most prestigious, high-performance cars right at your fingertips.',
      imagePath: 'assets/images/onboarding/onboarding_1.jpg',
    ),
    OnboardingContent(
      title: 'Flexible Buy & Rent',
      description: 'Choose whether you want to buy or rent with custom installment plans tailored specifically for you.',
      imagePath: 'assets/images/onboarding/onboarding_2.jpg',
    ),
    OnboardingContent(
      title: 'Fast & Secure Delivery',
      description: 'Experience seamless booking, 24/7 dedicated support and fully secure encrypted transactions.',
      imagePath: 'assets/images/onboarding/onboarding_3.jpg',
    ),
  ];

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('seen_onboarding', true);
    if (mounted) {
      context.go(AppRoute.kLoginPage);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColor.background,
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (_currentIndex < _slides.length - 1)
                    TextButton(
                      onPressed: _completeOnboarding,
                      child: Text(
                        'Skip',
                        style: TextStyle(
                          color: MyColor.textSecondary,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            // PageView slider
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _slides.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return OnboardingSlideWidget(content: _slides[index]);
                },
              ),
            ),
            // Indicators and Button
            Padding(
              padding: EdgeInsets.all(24.r),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _slides.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: EdgeInsets.symmetric(horizontal: 4.w),
                        height: 8.h,
                        width: _currentIndex == index ? 24.w : 8.w,
                        decoration: BoxDecoration(
                          color: _currentIndex == index
                              ? MyColor.accentBlue
                              : MyColor.borderColor,
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 32.h),
                  MainButton(
                    text: _currentIndex == _slides.length - 1 ? 'Get Started' : 'Next',
                    color: MyColor.accentBlue,
                    textColor: Colors.white,
                    borderRadius: BorderRadius.circular(20.r),
                    onPressed: () {
                      if (_currentIndex < _slides.length - 1) {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        _completeOnboarding();
                      }
                    },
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
