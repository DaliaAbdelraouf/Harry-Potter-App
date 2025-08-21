import 'package:flutter/material.dart';
import 'dart:ui';

import 'package:harry_potter_project/features/home/views/widgets/home_custom_container.dart';
import 'package:harry_potter_project/features/home/views/widgets/series_screen.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/background.jpeg',
            fit: BoxFit.cover,
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Container(
              color: Colors.black.withOpacity(0.2),
            ),
          ),
          SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 24),
                Image.asset(
                  'assets/images/harry_home.png',
                  width: 300,
                  height: 400,
                ),
                const Text(
                  'Welcome to Potterheads World!',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins Regular',
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Tap to start your journey.',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white70,
                  ),
                ),
               const  SizedBox(height: 16),
             Row (
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
               HomeIconButton(
                imagePath: 'assets/images/Icon_Home1.png',
                title: "Series",
                onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SeriesScreen()),
                );
              },
         
               ),
               const SizedBox(width: 16),
                HomeIconButton(
                imagePath: 'assets/images/Icon2.png',
                title: "Charchter",
                ),
               SizedBox(width: 16),
             const HomeIconButton(
                imagePath: 'assets/images/Icon3.png',
                title: "Spells",
                ),
              ],
            ),
              const SizedBox(height: 16),
              Row (
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
               HomeIconButton(
                imagePath: 'assets/images/HomeIcon4.png',
                title: "Places",
                ),
               SizedBox(width: 16),
               HomeIconButton(
                imagePath: 'assets/images/Icon5Map.png',
                title: "Map",
                ),
               SizedBox(width: 16),
               HomeIconButton(
                imagePath: 'assets/images/HomeIcon6.png',
                title: "Creatures",
                ),
              ],
            ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
