import 'package:evently/common/app_assets.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/providers/app_setteing_provider.dart';
import 'package:evently/screens/on_boarding_screen/on_boarding_screens.dart';
import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/common/widgets/custom_main_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
                    AppLocalizations.of(context)!.personalizeExperience,
                    style: TextStyle(
                      color: AppColors.mainColor,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Text(
                AppLocalizations.of(context)!.chooseThemeAndLanguage,
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.start,
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Text(
                        AppLocalizations.of(context)!.language,
                        style: TextStyle(
                          color: AppColors.mainColor,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Spacer(),
                      Switch(
                        value:
                            Provider.of<AppSetteingProvider>(
                              context,
                            ).currentLocale ==
                            'en',
                        onChanged: (value) {
                          Provider.of<AppSetteingProvider>(
                            context,
                            listen: false,
                          ).toggleTLocal();
                        },
                        activeThumbImage: AssetImage(AppAssets.enFlag),
                        activeThumbColor: AppColors.mainColor,
                        inactiveThumbColor: Colors.white,
                        inactiveThumbImage: AssetImage(AppAssets.arFlag),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      Text(
                        AppLocalizations.of(context)!.theme,
                        style: TextStyle(
                          color: AppColors.mainColor,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Spacer(),
                      Switch(
                        value:
                            Provider.of<AppSetteingProvider>(
                              context,
                            ).currentThemeMode ==
                            ThemeMode.dark,
                        onChanged: (value) {
                          Provider.of<AppSetteingProvider>(
                            context,
                            listen: false,
                          ).toggleTheme();
                        },
                        activeThumbImage: AssetImage(AppAssets.moonIcon),
                        activeThumbColor: Colors.black,
                        inactiveThumbImage: AssetImage(AppAssets.sunIcon),
                        inactiveThumbColor: Colors.white,
                      ),
                    ],
                  ),

                  CustomMainButton(
                    text: AppLocalizations.of(context)!.letsStart,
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
