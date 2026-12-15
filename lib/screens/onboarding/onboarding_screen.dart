import 'package:expense_pro/screens/onboarding/track_income.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:expense_pro/screens/login/login.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final controller = PageController();

  int currentIndex = 0;
  final int totalPages = 3;

  @override
  void dispose() {
    controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.only(bottom: 80),
        child: PageView(
          controller: controller,

          onPageChanged: (index) {
            setState(() {
              currentIndex = index;
            });
          },

          children: [
            TrackIncome_onborad(
              heading: "Track Income and Expenses",
              subheading:
                  "Manage your money effortlessly, track your daily income and expenses, and stay in control of your financial goals",
              lottie_url: "assets/animations/Add Expenses.json",
              colorname: Colors.blue,
            ),

            TrackIncome_onborad(
              heading: "Financial Report",
              subheading:
                  "Get a clear overview of your income and expenses. Track your financial activities and spending habits.",
              lottie_url: "assets/animations/finance.json",
              colorname: Colors.indigo,
            ),

            TrackIncome_onborad(
              heading: "Saving Goals",
              subheading:
                  "Set your savings goals and stay motivated. Track your progress and achieve your dreams.",
              lottie_url: "assets/animations/Savings.json",
              colorname: Colors.cyan,
            ),
          ],
        ),
      ),
      bottomSheet: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        height: 80,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Skip Button Code ------------------
            TextButton(
              onPressed: () {
                controller.animateToPage(
                  2,
                  duration: Duration(milliseconds: 800),
                  curve: Curves.linear,
                );
              },
              child: Text(
                "SKIP",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  fontFamily: "Poppins",
                ),
              ),
            ),

            Center(
              child: SmoothPageIndicator(
                controller: controller,
                count: 3,
                effect: WormEffect(
                  dotHeight: 8,
                  dotWidth: 8,
                  dotColor: Colors.blue.shade100,
                  activeDotColor: Colors.blue,
                ),
                onDotClicked: (index) => controller.animateToPage(
                  index,
                  duration: Duration(milliseconds: 400),
                  curve: Curves.easeIn,
                ),
              ),
            ),

            // Next Button Code --------------------------------------
            TextButton(
              onPressed: () async {
                if (currentIndex == totalPages - 1) {
                  final prefs = await SharedPreferences.getInstance();

                  await prefs.setBool("OnboardingScreen", true);

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => Login()),
                  );
                } else {
                  controller.nextPage(
                    duration: Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                  );
                }
              },
              child: Text(
                currentIndex == totalPages - 1 ? "LOG IN" : "NEXT",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  fontFamily: "Poppins",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
