import 'package:flutter/material.dart';
import 'package:harry_potter_project/features/onboarding/views/onboarding_screen_view.dart';
import 'package:harry_potter_project/features/splash/views/widgets/splash_view_body.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});
  static const String id = 'SplashView';
  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
 @override
  void initState() {
    navigationControl();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SplashViewBody(),
    );
  }

  void navigationControl() {
    Future.delayed(
      const Duration(seconds: 3),
      () {
        Navigator.pushNamed(context, OnboardingScreenView.id);
      },
    );
  }
}
