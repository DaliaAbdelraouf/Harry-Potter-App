import 'package:flutter/material.dart';
import 'package:harry_potter_project/features/onboarding/views/widgets/onboarding_screen_view_body.dart';

class OnboardingScreenView extends StatelessWidget {
  static const String id = 'OnboardingScreenView';
  const OnboardingScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: OnboardingScreenViewBody(),
      ),
    );
  }
}