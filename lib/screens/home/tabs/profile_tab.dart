import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/common/widgets/custom_dropdown_botton.dart';

import 'package:evently/common/widgets/profile_header.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/providers/app_setteing_provider.dart';
import 'package:evently/screens/auth/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ProfileHeader(),
        CustomDropdownBotton<String>(
          initialValue: 'en',
          text: AppLocalizations.of(context)!.language,
          items: [
            DropdownMenuItem(
              value: 'ar',
              child: Text(
                'Arabic',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                  color: AppColors.mainColor,
                ),
              ),
            ),
            DropdownMenuItem(
              value: 'en',
              child: Text(
                'English',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                  color: AppColors.mainColor,
                ),
              ),
            ),
          ],
          onChanged: (value) {
            if (value != null) {
              Provider.of<AppSetteingProvider>(
                context,
                listen: false,
              ).getAppLocal(value);
            }
          },
        ),
        CustomDropdownBotton<ThemeMode>(
          initialValue: Provider.of<AppSetteingProvider>(
            context,
            listen: false,
          ).currentThemeMode,

          text: AppLocalizations.of(context)!.theme,
          items: [
            DropdownMenuItem(
              value: ThemeMode.dark,
              child: Text(
                'Dark',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                  color: AppColors.mainColor,
                ),
              ),
            ),
            DropdownMenuItem(
              value: ThemeMode.light,
              child: Text(
                'Light',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                  color: AppColors.mainColor,
                ),
              ),
            ),
          ],
          onChanged: (ThemeMode? mode) {
            if (mode != null) {
              Provider.of<AppSetteingProvider>(
                context,
                listen: false,
              ).getThemeMode(mode);
            }
          },
        ),
        Spacer(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SizedBox(
            width: double.infinity,
            height: 56,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.errorColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(16),
                ),
              ),
              onPressed: () async {
                try {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => Center(
                      child: Container(
                        padding: EdgeInsets.all(30),
                        decoration: BoxDecoration(
                          color: Theme.of(context).scaffoldBackgroundColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: CircularProgressIndicator(),
                      ),
                    ),
                  );
                  await Future.delayed(Duration(seconds: 3));

                  Navigator.of(context).pop();

                  Fluttertoast.showToast(
                    msg: AppLocalizations.of(context)!.success,
                    backgroundColor: Colors.green,
                    toastLength: Toast.LENGTH_SHORT,
                  );

                  Navigator.of(
                    context,
                  ).pushReplacementNamed(LoginScreen.routeName);
                } catch (e) {
                  Navigator.of(context).pop();

                  Fluttertoast.showToast(
                    msg: AppLocalizations.of(context)!.error,
                    backgroundColor: Colors.red.withOpacity(0.7),
                    toastLength: Toast.LENGTH_SHORT,
                  );
                }
              },

              child: Row(
                spacing: 8,
                children: [
                  Icon(Icons.logout, color: Colors.white),
                  Text(
                    AppLocalizations.of(context)!.logout,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: 35),
      ],
    );
  }
}
