import 'package:evently/common/app_assets.dart';
import 'package:evently/common/network/auth_services.dart';
import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/common/widgets/custom_main_button.dart';
import 'package:evently/common/widgets/custom_textFilled.dart';
import 'package:evently/common/widgets/snakebar_helper.dart';
import 'package:evently/models/user_model.dart';
import 'package:evently/screens/home/main_layer.dart';
import 'package:flutter/material.dart';

class SignScreen extends StatefulWidget {
  const SignScreen({super.key});
  static const String routeName = '/SignScreen';

  @override
  State<SignScreen> createState() => _SignScreenState();
}

class _SignScreenState extends State<SignScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController rePasswordController = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Register')), //TODO:Localization
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(AppAssets.eventlyLogo, width: 136, height: 186),
                SizedBox(height: 24),
                CustomTextfilled(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please Enter Your Name";
                    }
                    return null;
                  },
                  controller: nameController,
                  hintText: 'Name',
                  prefixIconPath: AppAssets.userIcon,
                ),
                SizedBox(height: 16),
                CustomTextfilled(
                  validator: (value) {
                    bool isValidEmail = RegExp(
                      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
                    ).hasMatch(value ?? "");

                    if (isValidEmail == false) {
                      return "Email Not Vailed";
                    }
                    return null;
                  },
                  controller: emailController,
                  hintText: 'Email',
                  prefixIconPath: AppAssets.mailIcon,
                ),
                SizedBox(height: 16),
                CustomTextfilled(
                  isPassword: true,
                  validator: (value) {
                    String? validatePassword(String value) {
                      RegExp regex = RegExp(
                        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$',
                      );
                      if (value.isEmpty) {
                        return 'Please enter password';
                      } else {
                        if (!regex.hasMatch(value)) {
                          return 'Enter valid password';
                        } else {
                          return null;
                        }
                      }
                    }
                  },
                  controller: passwordController,
                  hintText: 'password',
                  prefixIconPath: AppAssets.passwordIcon,
                ),
                SizedBox(height: 16),
                CustomTextfilled(
                  isPassword: true,
                  validator: (value) {
                    if (value != passwordController.text) {
                      return "password not match";
                    }
                    return null;
                  },
                  controller: rePasswordController,
                  hintText: 'Re Password',
                  prefixIconPath: AppAssets.passwordIcon,
                ),
                SizedBox(height: 16),
                if (isLoading)
                  Center(child: CircularProgressIndicator())
                else
                  CustomMainButton(
                    text: 'Create Account',
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        try {
                          setState(() {
                            isLoading = true;
                          });
                          await AuthServices.registerNewUser(
                            UserModel(
                              email: emailController.text,
                              name: nameController.text,
                            ),
                            passwordController.text,
                          );
                          SnakebarHelper.showSuccessSnakeBar(
                            "Signed up",
                            context,
                          );
                          Navigator.of(
                            context,
                          ).pushReplacementNamed(MainLayer.routname);
                        } catch (e) {
                          SnakebarHelper.showErrorSnakeBar(
                            e.toString(),
                            context,
                          );
                        }
                      } else {
                        setState(() {
                          isLoading = false;
                        });
                      }
                    },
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
