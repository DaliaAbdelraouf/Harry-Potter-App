import 'package:flutter/material.dart';
import 'package:harry_potter_project/features/home/views/home_screen_view.dart';

class OnboardingScreenWidget extends StatelessWidget {
  const OnboardingScreenWidget({
    Key? key,
    this.text1,
    this.text2,
    this.text3,
    this.image,
    this.subtitle,
    this.button,
    required this.currentPage,
    required this.index,
    required this.splashData,
    required this.pageController,
  }) : super(key: key);

  final String? text1, text2, text3, image, subtitle, button;
  final int currentPage;
  final int index;
  final List<Map<String, String>> splashData;
  final PageController pageController;

  Widget buildDot({int? index}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(right: 5),
      height: 6,
      width: currentPage == index ? 7 : 6,
      decoration: BoxDecoration(
        color: currentPage == index
            ? const Color(0xffD98324)
            : const Color(0xFFD8D8D8),
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Modified: Added image as background layer using Stack
        SizedBox(
          width: double.infinity,
          height: MediaQuery.of(context).size.height * 0.55,
          child: Image.asset(
            image!,
            fit: BoxFit.cover,
          ),
        ),

        // Modified: Added foreground rounded container on bottom
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height * 0.46,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                // Modified: Rounded top corners
                topLeft: Radius.circular(100),
                topRight: Radius.circular(100),
              ),
            ),
            child: Column(
              children: [
                Text.rich(
                  TextSpan(
                    children: <TextSpan>[
                      TextSpan(
                        text: text1 ?? '',
                        style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontFamily: 'Harry P'),
                      ),
                      TextSpan(
                        text: text2 ?? '',
                        style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xffd98324),
                            fontFamily: 'Harry P'),
                      ),
                      TextSpan(
                        text: text3 ?? '',
                        style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontFamily: 'Harry P'),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  subtitle!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Harry P'),
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (int i = 0; i < splashData.length; i++)
                      buildDot(index: i),
                  ],
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    if (currentPage < splashData.length - 1) {
                      pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    } else {
                       Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomeScreenView(),
                          ),
                        );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    minimumSize: const Size(double.infinity, 48),
                  ),
                  child: Text(
                    button!,
                    style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontFamily: 'Harry P'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
