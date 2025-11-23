import 'package:evently/common/app_assets.dart';
import 'package:evently/screens/on_boarding_screen/on_boarding_screens.dart';
import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/common/widgets/custom_main_button.dart';
import 'package:flutter/material.dart';

class MainOnboardingScreen extends StatelessWidget {
  const MainOnboardingScreen({super.key});
  static const String routName = '/mainOnboardingScreen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            spacing: 28,
            children: [
              Image.asset(AppAssets.eventlyHeader, width: 159, height: 50),
              Image.asset(AppAssets.OnboardingImage1),
              Row(
                children: [
                  Text(
                    'Personalize Your Experience',
                    style: TextStyle(
                      color: AppColors.mainColor,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    'Choose your preferred theme and language to \n get started with a comfortable, tailored \n experience that suits your style.',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Text(
                        'Language',
                        style: TextStyle(
                          color: AppColors.mainColor,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Spacer(),
                      Switch(
                        value: false,
                        onChanged: (value) {},
                        activeThumbImage: AssetImage(AppAssets.enFlag),
                        inactiveThumbImage: AssetImage(AppAssets.arFlag),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      Text(
                        'Theme',
                        style: TextStyle(
                          color: AppColors.mainColor,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Spacer(),
                      Switch(
                        value: true,
                        onChanged: (value) {},

                        activeThumbImage: AssetImage(AppAssets.sunIcon),
                        inactiveThumbImage: AssetImage(AppAssets.moonIcon),
                      ),
                    ],
                  ),
                  CustomMainButton(
                    text: 'Let’s Start',
                    onPressed: () {
                      Navigator.of(
                        context,
                      ).pushNamed(OnBoardingScreens.routName);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
