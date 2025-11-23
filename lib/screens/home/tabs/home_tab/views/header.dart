import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/gen/assets.gen.dart';
import 'package:evently/models/category_model.dart';
import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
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
                        'Welcome Back ✨', //TODO:Localization
                        style: TextStyle(
                          color: AppColors.lightBgColor,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        'John Safwat',
                        style: TextStyle(
                          color: AppColors.lightBgColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 24,
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  Image.asset(
                    Assets.icons.sunIcon.path,
                    color: AppColors.lightBgColor,
                    width: 30,
                    height: 30,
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
                      onPressed: () {},
                      child: Text(
                        'EN',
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

class fillterView extends StatefulWidget {
  const fillterView({super.key});

  @override
  State<fillterView> createState() => _fillterViewState();
}

class _fillterViewState extends State<fillterView> {
  int currentId = CategoryModel.Categories.first.id;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        itemCount: CategoryModel.Categories.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          CategoryModel currentCategory = CategoryModel.Categories[index];
          bool isSelected = currentId == currentCategory.id;
          return FilterChip(
            selected: isSelected ? true : false,
            selectedColor: Theme.of(context).canvasColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(46),
            ),
            side: BorderSide(color: Theme.of(context).canvasColor),
            showCheckmark: false,
            backgroundColor: Theme.of(
              context,
            ).bottomNavigationBarTheme.backgroundColor,
            label: Row(
              children: [
                Icon(
                  currentCategory.icon,
                  color: isSelected
                      ? Theme.of(context).focusColor
                      : AppColors.lightBgColor,
                ),
                SizedBox(width: 8),
                Text(
                  currentCategory.name,
                  style: TextStyle(
                    color: isSelected
                        ? Theme.of(context).focusColor
                        : AppColors.lightBgColor,
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
            onSelected: (value) {
              setState(() {
                currentId = currentCategory.id;
              });
            },
          );
        },

        separatorBuilder: (BuildContext context, int index) {
          return SizedBox(width: 10);
        },
      ),
    );
  }
}
