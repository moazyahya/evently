import 'package:evently/common/app_assets.dart';
import 'package:evently/screens/auth/login_screen.dart';
import 'package:evently/screens/on_boarding_screen/page_details.dart';
import 'package:evently/common/theme/app_colors.dart';
import 'package:flutter/material.dart';

class OnBoardingScreens extends StatefulWidget {
  const OnBoardingScreens({super.key});
  static const String routName = '/onBoardingScreens';

  @override
  State<OnBoardingScreens> createState() => _OnBoardingScreensState();
}

class _OnBoardingScreensState extends State<OnBoardingScreens> {
  PageController controller = PageController();
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                onPageChanged: (value) {
                  setState(() {
                    currentIndex = value;
                  });
                },
                controller: controller,
                children: [
                  PageDetails(
                    height: 39,
                    image: AppAssets.OnboardingImage2,
                    text1: 'Find Events That Inspire You',
                    text2:
                        'Dive into a world of events crafted to fit your \n unique interests. Whether youre into live \n music, art workshops, professional networking,\n or simply discovering new experiences, we\n have something for everyone. Our curated\n recommendations will help you explore,\n connect, and make the most of every\n opportunity around you.',
                  ),
                  PageDetails(
                    height: 44,
                    image: AppAssets.OnboardingImage3,
                    text1: 'Effortless Event Planning',
                    text2:
                        'Dive into a world of events crafted to fit your \n unique interests. Whether youre into live \n music, art workshops, professional networking,\n or simply discovering new experiences, we\n have something for everyone. Our curated\n recommendations will help you explore,\n connect, and make the most of every\n opportunity around you.',
                  ),
                  PageDetails(
                    height: 39,
                    image: AppAssets.OnboardingImage4,
                    text1: 'Connect with Friends & Share \n Moments',
                    text2:
                        'Make every event memorable by sharing the\n experience with others. Our platform lets you\n invite friends, keep everyone in the loop, and \ncelebrate moments together. Capture and\n share the excitement with your network, so\n you can relive the highlights and cherish the\n memories.',
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  currentIndex > 0
                      ? InkWell(
                          onTap: () {
                            controller.previousPage(
                              duration: Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                          child: Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppColors.mainColor,
                                width: 2,
                              ),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Icon(
                                Icons.arrow_back,
                                size: 25,
                                color: AppColors.mainColor,
                              ),
                            ),
                          ),
                        )
                      : SizedBox(width: 130),
                  currentIndex > 0 ? SizedBox(width: 100) : SizedBox(width: 0),
                  Row(
                    children: [
                      for (int i = 0; i < 3; i++)
                        AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          margin: EdgeInsets.symmetric(horizontal: 11),
                          width: i == currentIndex ? 18 : 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: i == currentIndex
                                ? AppColors.mainColor
                                : Theme.of(context).hoverColor,
                            borderRadius: BorderRadius.circular(
                              i == currentIndex ? 50 : 100,
                            ),
                          ),
                        ),
                    ],
                  ),
                  Spacer(),
                  InkWell(
                    onTap: () {
                      if (currentIndex < 2) {
                        controller.nextPage(
                          duration: Duration(microseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => LoginScreen(),
                          ),
                        );
                        ;
                      }
                    },
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.mainColor,
                          width: 2,
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Icon(
                          Icons.arrow_forward,
                          size: 25,
                          color: AppColors.mainColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 11),
          ],
        ),
      ),
    );
  }
}
