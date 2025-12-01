import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/l10n/category_localization.dart';
import 'package:evently/models/category_model.dart';
import 'package:evently/providers/events_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class fillterView extends StatelessWidget {
  const fillterView({super.key});

  @override
  Widget build(BuildContext context) {
    int currentId = Provider.of<EventsProvider>(context).selectedCat;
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
              textDirection: TextDirection.ltr,

              children: [
                Icon(
                  currentCategory.icon,
                  color: isSelected
                      ? Theme.of(context).focusColor
                      : AppColors.lightBgColor,
                ),
                SizedBox(width: 8),
                Text(
                  AppLocalizations.of(
                    context,
                  )!.getCategoryName(currentCategory.id),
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
              Provider.of<EventsProvider>(
                context,
                listen: false,
              ).editSelectedCat(currentCategory.id);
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
