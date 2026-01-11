import 'package:flutter/material.dart';
import 'package:islami/models/onBoarding.dart';
import 'package:islami/utiles/app_assets.dart';
import 'package:islami/utiles/app_colors.dart';
import 'package:islami/utiles/app_routes.dart';
import 'package:islami/utiles/app_styles.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: onboardingPages.length,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                final page = onboardingPages[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        AppAssets.logo,
                        
                      ),
                      const SizedBox(height: 30),
                      Image.asset(
                        page.image,
                        height: height * 0.4,
                      ),
                      const SizedBox(height: 30),
                      Text(
                        page.title,
                        textAlign: TextAlign.center,
                        style: AppStyles.bold24Primary
                      ),
                      const SizedBox(height: 30),
                      Text(
                        page.description,
                        textAlign: TextAlign.center,
                        style: AppStyles.bold20Primary
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // Dots Indicator
         

          const SizedBox(height: 20),

          // Buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                currentPage > 0
                    ? TextButton(
                        onPressed: () {
                          _pageController.previousPage(
                              duration: Duration(milliseconds: 300),
                              curve: Curves.ease);
                        },
                        child: Text(
                          "Back",
                          style: AppStyles.bold16Primary,
                        ),
                      )
                    : SizedBox(width: 60), // empty space
                 Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              onboardingPages.length,
              (index) => AnimatedContainer(
                duration: Duration(milliseconds: 300),
                margin: EdgeInsets.symmetric(horizontal: 4),
                width: currentPage == index ? 20 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: currentPage == index
                      ? AppColors.primaryColor
                      : Colors.grey,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
                TextButton(
                  onPressed: () {
                    if (currentPage == onboardingPages.length - 1) {
                      Navigator.of(context).pushNamed(AppRoutes.HomeRouteName);
                    } else {
                      _pageController.nextPage(
                        duration: Duration(milliseconds: 300),
                        curve: Curves.ease,
                      );
                    }
                  },
                  child: Text(
                    currentPage == onboardingPages.length - 1
                        ? "Finish"
                        : "Next",
                    style: AppStyles.bold16Primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
