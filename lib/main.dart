import 'package:evently/screens/auth/forget_password_screen.dart';
import 'package:evently/screens/auth/login_screen.dart';
import 'package:evently/screens/auth/sign_screen.dart';
import 'package:evently/screens/home/main_layer.dart';
import 'package:evently/screens/on_boarding_screen/main_onBoarding_screen.dart';
import 'package:evently/screens/on_boarding_screen/on_boarding_screens.dart';
import 'package:evently/common/theme/app_theme.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      routes: {
        LoginScreen.routeName: (_) => LoginScreen(),
        SignScreen.routeName: (_) => SignScreen(),
        ForgetPasswordScreen.routeName: (_) => ForgetPasswordScreen(),
        MainOnboardingScreen.routName: (_) => MainOnboardingScreen(),
        OnBoardingScreens.routName: (_) => OnBoardingScreens(),
        MainLayer.routname: (_) => MainLayer(),
      },
      initialRoute: FirebaseAuth.instance.currentUser?.uid == null
          ? LoginScreen.routeName
          : MainLayer.routname,
    );
  }
}
