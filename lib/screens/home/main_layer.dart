import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/gen/assets.gen.dart';
import 'package:evently/screens/home/tabs/home_tab/home_tab.dart';
import 'package:flutter/material.dart';

class MainLayer extends StatefulWidget {
  const MainLayer({super.key});
  static String routname = '/mainlayer';
  @override
  State<MainLayer> createState() => _MainLayerState();
}

class _MainLayerState extends State<MainLayer> {
  int currentIndex = 0;
  List<Widget> tabs = [
    HomeTab(),
    Container(color: Colors.amber),
    Container(color: Colors.blue),
    Container(color: Colors.red),
  ];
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
          onPressed: () {},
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
              label: 'Home', //TODO:Localization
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
              label: 'Location',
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
              label: 'Favourite',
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
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
