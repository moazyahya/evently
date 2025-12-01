import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/common/views/fillter_View.dart';
import 'package:evently/gen/assets.gen.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/providers/app_setteing_provider.dart';
import 'package:evently/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    CurrentAuthProvider provider = Provider.of<CurrentAuthProvider>(context);
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).bottomNavigationBarTheme.backgroundColor,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppLocalizations.of(
                          context,
                        )!.welcomeback, //TODO:Localization
                        style: TextStyle(
                          color: AppColors.lightBgColor,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        provider.userModel?.name ?? '',
                        style: TextStyle(
                          color: AppColors.lightBgColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 24,
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  InkWell(
                    onTap: () {
                      Provider.of<AppSetteingProvider>(
                        context,
                        listen: false,
                      ).toggleTheme();
                    },

                    child: Image.asset(
                      Assets.icons.sunIcon.path,
                      color: AppColors.lightBgColor,
                      width: 30,
                      height: 30,
                    ),
                  ),
                  SizedBox(width: 10),
                  SizedBox(
                    width: 30,
                    height: 30,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        padding: EdgeInsets.zero,
                        backgroundColor: AppColors.lightBgColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        Provider.of<AppSetteingProvider>(
                          context,
                          listen: false,
                        ).toggleTLocal();
                      },
                      child: Text(
                        Localizations.localeOf(
                          context,
                        ).languageCode.toUpperCase(),
                        style: TextStyle(
                          color: Theme.of(
                            context,
                          ).bottomNavigationBarTheme.backgroundColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  Image.asset(Assets.icons.locationIconUnselected.path),
                  SizedBox(width: 10),
                  Text(
                    'Cairo , Egypt',
                    style: TextStyle(
                      color: AppColors.lightBgColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              fillterView(),
            ],
          ),
        ),
      ),
    );
  }
}
