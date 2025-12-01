import 'package:evently/common/app_assets.dart';
import 'package:evently/common/network/auth_services.dart';
import 'package:evently/common/network/events_services.dart';
import 'package:evently/common/widgets/snakebar_helper.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/models/user_model.dart';
import 'package:evently/providers/app_setteing_provider.dart';
import 'package:evently/screens/auth/forget_password_screen.dart';
import 'package:evently/screens/auth/sign_screen.dart';
import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/common/widgets/custom_main_button.dart';
import 'package:evently/common/widgets/custom_outlined_button.dart';
import 'package:evently/common/widgets/custom_textFilled.dart';
import 'package:evently/screens/home/main_layer.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static const String routeName = '/loginCsreen';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                    bool isValidEmail = RegExp(
                      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
                    ).hasMatch(value ?? "");

                    if (isValidEmail == false) {
                      return AppLocalizations.of(context)!.invalidEmail;
                    }
                    return null;
                  },
                  controller: emailController,
                  hintText: AppLocalizations.of(
                    context,
                  )!.email, //TODO:Localization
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
                        AppLocalizations.of(context)!.forgetPassword,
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
                if (isLoading)
                  Center(child: CircularProgressIndicator())
                else
                  CustomMainButton(
                    text: AppLocalizations.of(context)!.login,
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        try {
                          setState(() {
                            isLoading = true;
                          });
                          UserModel? user = await AuthServices.login(
                            emailController.text,
                            passwordController.text,
                          );

                          SnakebarHelper.showSuccessSnakeBar(
                            AppLocalizations.of(context)!.loggedIn,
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
                        text: AppLocalizations.of(context)!.dontHaveAccount,
                      ),
                      TextSpan(
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.of(
                              context,
                            ).pushNamed(SignScreen.routeName);
                          },
                        text: AppLocalizations.of(context)!.createAccount,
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
                        AppLocalizations.of(context)!.or,
                        style: Theme.of(context).textTheme.titleMedium!
                            .copyWith(color: AppColors.mainColor),
                      ),
                      Expanded(child: Divider(thickness: 1, indent: 16)),
                    ],
                  ),
                ),
                SizedBox(height: 24),
                CustomOutlinedButton(
                  onPressed: () async {
                    try {
                      var user = await EventsServices.signInWithGoogle();
                      if (user == null) {
                        Fluttertoast.showToast(
                          msg: AppLocalizations.of(context)!.loginCancel,
                          backgroundColor: Colors.red,
                        );
                        return;
                      }
                      UserModel userModel = UserModel(
                        uid: user.user!.uid,
                        name: user.user!.displayName ?? "",
                        email: user.user!.email ?? "",
                      );
                      await AuthServices.addUserInfo(userModel);

                      Fluttertoast.showToast(
                        msg: AppLocalizations.of(context)!.loggedIn,
                        backgroundColor: Colors.green,
                      );
                      Navigator.of(
                        context,
                      ).pushReplacementNamed(MainLayer.routname);
                    } catch (e) {
                      Fluttertoast.showToast(
                        msg: AppLocalizations.of(context)!.error,
                        backgroundColor: Colors.red,
                      );
                    }
                  },

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 10,
                    children: [
                      Image.asset(AppAssets.googleIcon, width: 25, height: 25),
                      Text(
                        AppLocalizations.of(context)!.loginWithGoogle,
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
                  value:
                      Provider.of<AppSetteingProvider>(context).currentLocale ==
                      'en',
                  onChanged: (value) {
                    Provider.of<AppSetteingProvider>(
                      context,
                      listen: false,
                    ).toggleTLocal();
                  },

                  activeThumbImage: AssetImage(AppAssets.enFlag),
                  activeTrackColor: AppColors.mainColor,
                  inactiveThumbImage: AssetImage(AppAssets.arFlag),
                  inactiveTrackColor: AppColors.mainColor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
