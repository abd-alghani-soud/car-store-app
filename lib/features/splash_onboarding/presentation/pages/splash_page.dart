import 'package:car_store_app/core/constants/my_color.dart';
import 'package:car_store_app/core/route/app_route.dart';
import 'package:car_store_app/core/services/shared_preferences_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  bool _isDark = false;

  @override
  void initState() {
    super.initState();
    final theme = SharedPreferencesService.getTheme();
    _isDark = theme == 'dark';
    _navigateToNext();
  }

  Future<void> _navigateToNext() async {
    await Future.delayed(const Duration(milliseconds: 1800));
    if (!mounted) return;

    final prefs = await SharedPreferences.getInstance();
    final bool seenOnboarding = prefs.getBool('seen_onboarding') ?? false;
    final String? token = SharedPreferencesService.getToken();

    if (!seenOnboarding) {
      context.go(AppRoute.kOnboardingPage);
    } else if (token != null && token.isNotEmpty) {
      context.go(AppRoute.kMainPage);
    } else {
      context.go(AppRoute.kLoginPage);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = _isDark ? const Color(0xFF0B0F19) : const Color(0xFFF1F5F9);
    final cardBg = _isDark ? const Color(0xFF1E293B) : Colors.white;
    final textColor = _isDark ? Colors.white : const Color(0xFF0F172A);

    return Scaffold(
      backgroundColor: bgColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 140.w,
              height: 140.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: cardBg,
                boxShadow: [
                  BoxShadow(
                    color: MyColor.accentBlue.withOpacity(0.3),
                    blurRadius: 30,
                    spreadRadius: 10,
                  ),
                ],
              ),
              child: Padding(
                padding: EdgeInsets.all(20.r),
                child: Image.asset(
                  'assets/images/logo/app_logo.png',
                  fit: BoxFit.contain,
                ),
              ),
            ).animate().fadeIn(duration: 600.ms).scale(begin: const Offset(0.7, 0.7)),
            SizedBox(height: 24.h),
            Text(
              'Car Store',
              style: TextStyle(
                color: textColor,
                fontSize: 28.sp,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.3, end: 0),
            SizedBox(height: 8.h),
            Text(
              'Luxury & Performance',
              style: TextStyle(
                color: MyColor.textSecondary,
                fontSize: 14.sp,
                letterSpacing: 2,
              ),
            ).animate().fadeIn(delay: 500.ms),
          ],
        ),
      ),
    );
  }
}
