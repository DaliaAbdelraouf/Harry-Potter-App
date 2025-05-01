import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:flutter/material.dart';
import 'package:harry_potter_project/features/onboarding/views/widgets/onboarding_screen_widget.dart';

class OnboardingScreenViewBody extends StatefulWidget {
  const OnboardingScreenViewBody({super.key});

  @override
  State<OnboardingScreenViewBody> createState() =>
      _OnboardingScreenViewBodyState();
}

class _OnboardingScreenViewBodyState extends State<OnboardingScreenViewBody> {
  int currentPage = 0;
  late PageController pageController;

  List<Map<String, String>> splashData = [
    {
      "image": "assets/images/Harry.jpeg",
      "text1": "Welcome to Potterheads World ",
      "text2": " Unlock the Magic ",
      "subtitle":
          "Dive into the enchanting world of Hogwarts and beyond. Your magical journey starts here!",
      "button": "Next"
    },
    {
      "image": "assets/images/Hogwarts-Houses1.jpg",
      "text1": "Explore the Map ",
      "text2": "Discover Hidden Secrets",
      "subtitle":
          "Tap into iconic places from the wizarding world — from the Great Hall to the Forbidden Forest.",
      "button": "Next"
    },
    {
      "image": "assets/images/Hogwarts-Houses2.jpg",
      "text1": "Learn About Every Character",
      "text2": " Know Your Wizards",
      "subtitle":
          "Meet your favorite characters, learn their stories, and uncover deep lore from the magical realm.",
      "button": "Let's Go"
    },
  ];

  @override
  void initState() {
    super.initState();
    pageController =
        PageController(initialPage: 0); //to navigate between the pages
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading:
            false, // Prevents the back button from appearing
        backgroundColor: Colors.white,

        title: Container(
          padding: const EdgeInsets.only(top: 10), // Add top padding
          child: Image.asset(
            "assets/images/logo.png",
            width: 80,
            height: 35,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              // Navigator.pushReplacement(
              //   context,
              //   MaterialPageRoute(
              //     builder: (context) => const CreateAccountView(),
              //   ),
              // );
            },
            child: const Text(
              'Skip',
              style: TextStyle(
                  color: Colors.grey, fontSize: 16, fontFamily: 'Harry P'),
            ),
          ),
        ],
      ),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          children: <Widget>[
            Expanded(
              flex:
                  3, // take three times the vertical space of other widgets in the same parent

              child: PageView.builder(
                controller: pageController,
                onPageChanged: (value) {
                  setState(() {
                    currentPage = value;
                  });
                },
                itemCount: splashData.length,
                itemBuilder: (context, index) => OnboardingScreenWidget(
                  //takes index to show the right content
                  text1: splashData[index]['text1'],
                  text2: splashData[index]['text2'],
                  text3: splashData[index]['text3'],
                  image: splashData[index]["image"],
                  subtitle: splashData[index]["subtitle"],
                  button: splashData[index]["button"],
                  splashData:
                      splashData, //passing the splashData list to use it later
                  currentPage: currentPage,
                  index: index,
                  pageController: pageController,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
