import 'package:flutter/material.dart';
import 'package:harry_potter_project/features/home/views/widgets/home_screen_view_body.dart';

class HomeScreenView extends StatelessWidget {
  const HomeScreenView({super.key});
   static const String id = 'HomeScreenView';

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: HomeViewBody(),
      ),
    );
  }
}