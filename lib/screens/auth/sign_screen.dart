import 'package:evently/common/app_assets.dart';
import 'package:evently/common/network/auth_services.dart';
import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/common/widgets/custom_main_button.dart';
import 'package:evently/common/widgets/custom_textFilled.dart';
import 'package:evently/common/widgets/snakebar_helper.dart';
import 'package:evently/l10n/app_localizations.dart';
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
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.register),
      ), //TODO:Localization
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
                      return AppLocalizations.of(context)!.enterName;
                    }
                    return null;
                  },
                  controller: nameController,
                  hintText: AppLocalizations.of(context)!.name,
                  prefixIconPath: AppAssets.userIcon,
                ),
                SizedBox(height: 16),
                CustomTextfilled(
                  validator: (value) {
                    bool isValidEmail = RegExp(
                      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
                    ).hasMatch(value ?? "");

                    if (isValidEmail == false) {
                      return AppLocalizations.of(context)!.invalidEmail;
                    }
                    return null;
                  },
                  controller: emailController,
                  hintText: AppLocalizations.of(context)!.email,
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
                        return AppLocalizations.of(context)!.enterPassword;
                      } else {
                        if (!regex.hasMatch(value)) {
                          return AppLocalizations.of(context)!.invalidPassword;
                        } else {
                          return null;
                        }
                      }
                    }
                  },
                  controller: passwordController,
                  hintText: AppLocalizations.of(context)!.password,
                  prefixIconPath: AppAssets.passwordIcon,
                ),
                SizedBox(height: 16),
                CustomTextfilled(
                  isPassword: true,
                  validator: (value) {
                    if (value != passwordController.text) {
                      return AppLocalizations.of(context)!.passwordMismatch;
                    }
                    return null;
                  },
                  controller: rePasswordController,
                  hintText: AppLocalizations.of(context)!.rePassword,
                  prefixIconPath: AppAssets.passwordIcon,
                ),
                SizedBox(height: 16),
                if (isLoading)
                  Center(child: CircularProgressIndicator())
                else
                  CustomMainButton(
                    text: AppLocalizations.of(context)!.createAccount,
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
                            AppLocalizations.of(context)!.signedUp,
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
                          setState(() {
                            isLoading = false;
                          });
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
                      TextSpan(
                        text: AppLocalizations.of(context)!.alreadyHaveAccount,
                      ),
                      TextSpan(
                        text: AppLocalizations.of(context)!.login,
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
