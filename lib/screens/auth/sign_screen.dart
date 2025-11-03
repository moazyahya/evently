import 'package:evently/common/app_assets.dart';
import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/widgets/custom_main_button.dart';

import 'package:evently/widgets/custom_textFilled.dart';
import 'package:flutter/material.dart';

class SignScreen extends StatelessWidget {
  const SignScreen({super.key});
  static const String routeName = '/SignScreen';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Register')),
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
                  hintText: 'Name',
                  prefixIconPath: AppAssets.userIcon,
                ),
                SizedBox(height: 16),
                CustomTextfilled(
                  hintText: 'Email',
                  prefixIconPath: AppAssets.mailIcon,
                ),
                SizedBox(height: 16),
                CustomTextfilled(
                  hintText: 'password',
                  prefixIconPath: AppAssets.passwordIcon,
                ),
                SizedBox(height: 16),
                CustomTextfilled(
                  hintText: 'Re Password',
                  prefixIconPath: AppAssets.passwordIcon,
                ),
                SizedBox(height: 16),

                CustomMainButton(
                  text: 'Create Account',
                  onPressed: () {},
                ), //TODO:localozation
                SizedBox(height: 24),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: 'Already Have Account ?'),
                      TextSpan(
                        text: ' Login ',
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
    ;
  }
}
