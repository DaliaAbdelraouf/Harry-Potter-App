import 'package:flutter/material.dart';
import 'package:harry_potter_project/features/home/views/home_screen_view.dart';
import 'package:harry_potter_project/features/onboarding/views/onboarding_screen_view.dart';

import 'features/splash/views/splash_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Hide the debug banner
      theme: ThemeData(
          scaffoldBackgroundColor: const Color.fromARGB(255, 255, 255, 255)),
      routes: {
        SplashView.id: (context) => const SplashView(),
        OnboardingScreenView.id: (context) => const OnboardingScreenView(),
        HomeScreenView.id: (context) => const HomeScreenView(),
      },
      initialRoute: SplashView.id,
    );
  }
}
