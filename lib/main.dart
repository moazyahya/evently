import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/providers/app_setteing_provider.dart';
import 'package:evently/providers/auth_provider.dart';
import 'package:evently/screens/auth/forget_password_screen.dart';
import 'package:evently/screens/auth/login_screen.dart';
import 'package:evently/screens/auth/sign_screen.dart';
import 'package:evently/screens/home/google_maps/google_maps_screen.dart';
import 'package:evently/screens/home/main_layer.dart';
import 'package:evently/screens/home/new_event/new_event.dart';
import 'package:evently/screens/home/tabs/home_tab.dart';
import 'package:evently/screens/on_boarding_screen/main_onBoarding_screen.dart';
import 'package:evently/screens/on_boarding_screen/on_boarding_screens.dart';
import 'package:evently/common/theme/app_theme.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final prefs = await SharedPreferences.getInstance();
  final bool isFirstTime = prefs.getBool('isFirstTime') ?? true;

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppSetteingProvider()),
        ChangeNotifierProvider(create: (_) => CurrentAuthProvider()),
      ],
      child: MyApp(isFirstTime: isFirstTime),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool isFirstTime;

  const MyApp({super.key, required this.isFirstTime});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale(Provider.of<AppSetteingProvider>(context).currentLocale),
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: Provider.of<AppSetteingProvider>(context).currentThemeMode,
      routes: {
        LoginScreen.routeName: (_) => LoginScreen(),
        SignScreen.routeName: (_) => SignScreen(),
        ForgetPasswordScreen.routeName: (_) => ForgetPasswordScreen(),
        MainOnboardingScreen.routName: (_) => MainOnboardingScreen(),
        OnBoardingScreens.routName: (_) => OnBoardingScreens(),
        MainLayer.routname: (_) => MainLayer(),
        NewEvent.routeName: (_) => NewEvent(),
        HomeTab.routeName: (_) => HomeTab(),
        GoogleMapsScreen.routName: (_) => GoogleMapsScreen(),
      },
      initialRoute: isFirstTime
          ? MainOnboardingScreen.routName
          : (FirebaseAuth.instance.currentUser?.uid == null
                ? LoginScreen.routeName
                : MainLayer.routname),
    );
  }
}
