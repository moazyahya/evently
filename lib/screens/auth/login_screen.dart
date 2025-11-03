import 'package:evently/common/app_assets.dart';
import 'package:evently/screens/auth/forget_password_screen.dart';
import 'package:evently/screens/auth/sign_screen.dart';
import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/widgets/custom_main_button.dart';
import 'package:evently/widgets/custom_outlined_button.dart';
import 'package:evently/widgets/custom_textFilled.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  static const String routeName = '/loginCsreen';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(AppAssets.eventlyLogo, width: 136, height: 186),
                SizedBox(height: 24),
                CustomTextfilled(
                  hintText: 'Email',
                  prefixIconPath: AppAssets.mailIcon,
                ),
                SizedBox(height: 16),
                CustomTextfilled(
                  hintText: 'password',
                  prefixIconPath: AppAssets.passwordIcon,
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(
                          context,
                        ).pushNamed(ForgetPasswordScreen.routeName);
                      },
                      child: Text(
                        'Forget Password?',
                        style: TextStyle(
                          color: AppColors.mainColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.mainColor,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ],
                ),
                CustomMainButton(
                  text: 'Login',
                  onPressed: () {},
                ), //TODO:localozation
                SizedBox(height: 24),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: 'Don’t Have Account ?'),
                      TextSpan(
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.of(
                              context,
                            ).pushNamed(SignScreen.routeName);
                          },
                        text: ' Create Account',
                        style: TextStyle(
                          color: AppColors.mainColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.mainColor,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 26),
                  child: Row(
                    children: [
                      Expanded(child: Divider(thickness: 1, endIndent: 16)),
                      Text(
                        'Or',
                        style: Theme.of(context).textTheme.titleMedium!
                            .copyWith(color: AppColors.mainColor),
                      ),
                      Expanded(child: Divider(thickness: 1, indent: 16)),
                    ],
                  ),
                ),
                SizedBox(height: 24),
                CustomOutlinedButton(
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 10,
                    children: [
                      Image.asset(AppAssets.googleIcon, width: 25, height: 25),
                      Text(
                        'Login With Google',
                        style: TextStyle(
                          color: AppColors.mainColor,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24),
                Switch(
                  value: true,
                  onChanged: (value) {},
                  activeThumbImage: AssetImage(AppAssets.enFlag),
                  inactiveThumbImage: AssetImage(AppAssets.arFlag),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
