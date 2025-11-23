import 'package:evently/common/app_assets.dart';
import 'package:evently/common/widgets/custom_main_button.dart';
import 'package:flutter/material.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});
  static const String routeName = '/forgetPasswordScreen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Forget Password')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            Image.asset(AppAssets.forgetPassImage),
            SizedBox(height: 24),
            CustomMainButton(
              text: 'Reset Password',
              onPressed: () {},
            ), //TODO:localization
          ],
        ),
      ),
    );
  }
}
