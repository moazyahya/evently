import 'package:evently/screens/auth/forget_password_screen.dart';
import 'package:evently/screens/auth/login_screen.dart';
import 'package:evently/screens/auth/sign_screen.dart';
import 'package:evently/screens/on_boarding_screen/main_onBoarding_screen.dart';
import 'package:evently/screens/on_boarding_screen/on_boarding_screens.dart';
import 'package:evently/common/theme/app_theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routes: {
        LoginScreen.routeName: (_) => LoginScreen(),
        SignScreen.routeName: (_) => SignScreen(),
        ForgetPasswordScreen.routeName: (_) => ForgetPasswordScreen(),
        MainOnboardingScreen.routName: (_) => MainOnboardingScreen(),
        OnBoardingScreens.routName: (_) => OnBoardingScreens(),
      },
      initialRoute: MainOnboardingScreen.routName,
    );
  }
}
