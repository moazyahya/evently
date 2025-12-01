import 'package:evently/common/network/auth_services.dart';
import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/gen/assets.gen.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/models/user_model.dart';
import 'package:evently/providers/auth_provider.dart';
import 'package:evently/screens/home/new_event/new_event.dart';
import 'package:evently/screens/home/tabs/fav_tab.dart';
import 'package:evently/screens/home/tabs/home_tab.dart';
import 'package:evently/screens/home/tabs/location_tab.dart';
import 'package:evently/screens/home/tabs/profile_tab.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MainLayer extends StatefulWidget {
  const MainLayer({super.key});
  static String routname = '/mainlayer';
  @override
  State<MainLayer> createState() => _MainLayerState();
}

class _MainLayerState extends State<MainLayer> {
  int currentIndex = 0;
  List<Widget> tabs = [HomeTab(), LocationTab(), FavTab(), ProfileTab()];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    initiateUser();
  }

  initiateUser() async {
    UserModel? user = await AuthServices.getUserInfo(
      FirebaseAuth.instance.currentUser!.uid,
    );
    Provider.of<CurrentAuthProvider>(
      context,
      listen: false,
    ).setCurrentUser(user!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[currentIndex],
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Container(
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.lightBgColor,
        ),
        child: FloatingActionButton(
          onPressed: () {
            Navigator.of(context).pushNamed(NewEvent.routeName);
          },
          backgroundColor: Theme.of(
            context,
          ).bottomNavigationBarTheme.backgroundColor,
          shape: CircleBorder(),
          child: Icon(Icons.add, size: 40, color: AppColors.lightBgColor),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        padding: EdgeInsets.zero,
        // clipBehavior: Clip.antiAliasWithSaveLayer,
        shape: CircularNotchedRectangle(),
        child: BottomNavigationBar(
          onTap: (value) {
            setState(() {
              currentIndex = value;
            });
          },
          currentIndex: currentIndex,
          items: [
            BottomNavigationBarItem(
              activeIcon: Image.asset(
                Assets.icons.homeIconSelected.path,
                width: 20,
                height: 20,
              ),
              icon: Image.asset(
                Assets.icons.homeIconUnselected.path,
                width: 20,
                height: 20,
              ),
              label: AppLocalizations.of(context)!.home, //TODO:Localization
            ),
            BottomNavigationBarItem(
              activeIcon: Image.asset(
                Assets.icons.locationIconSelected.path,
                width: 20,
                height: 20,
              ),
              icon: Image.asset(
                Assets.icons.locationIconUnselected.path,
                width: 20,
                height: 20,
              ),
              label: AppLocalizations.of(context)!.location,
            ),
            BottomNavigationBarItem(
              activeIcon: Image.asset(
                Assets.icons.favIconSelected.path,
                width: 20,
                height: 20,
              ),
              icon: Image.asset(
                Assets.icons.favIconUnselected.path,
                width: 20,
                height: 20,
              ),
              label: AppLocalizations.of(context)!.favourite,
            ),
            BottomNavigationBarItem(
              activeIcon: Image.asset(
                Assets.icons.profileIconSelected.path,
                width: 20,
                height: 20,
              ),
              icon: Image.asset(
                Assets.icons.profileIconUnselected.path,
                width: 20,
                height: 20,
              ),
              label: AppLocalizations.of(context)!.profile,
            ),
          ],
        ),
      ),
    );
  }
}
