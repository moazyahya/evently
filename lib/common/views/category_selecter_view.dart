import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/l10n/category_localization.dart';
import 'package:evently/models/category_model.dart';
import 'package:flutter/material.dart';

class CategorySelecterView extends StatelessWidget {
  const CategorySelecterView({
    super.key,
    required this.selectedCtegory,
    required this.onChanged,
  });
  final CategoryModel selectedCtegory;
  final void Function(CategoryModel) onChanged;
  @override
  Widget build(BuildContext context) {
    List<CategoryModel> categories = CategoryModel.Categories.sublist(1);
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            selectedCtegory.designPath!,
            height: (200 / 817) * MediaQuery.heightOf(context),
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(height: 16),
        SizedBox(
          height: 40,
          child: ListView.separated(
            separatorBuilder: (context, index) => SizedBox(width: 10),
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              CategoryModel currentcategory = categories[index];
              bool isSelected = currentcategory.id == selectedCtegory.id;
              return FilterChip(
                selected: isSelected ? true : false,
                selectedColor: AppColors.mainColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(46),
                ),
                side: isSelected
                    ? null
                    : BorderSide(color: AppColors.mainColor),
                showCheckmark: false,
                backgroundColor: isSelected
                    ? AppColors.mainColor
                    : Theme.of(context).scaffoldBackgroundColor,
                label: Row(
                  textDirection: TextDirection.ltr,
                  children: [
                    Icon(
                      currentcategory.icon,
                      color: isSelected
                          ? Theme.of(context).scaffoldBackgroundColor
                          : AppColors.mainColor,
                    ),
                    SizedBox(width: 8),
                    Text(
                      AppLocalizations.of(
                        context,
                      )!.getCategoryName(currentcategory.id),
                      style: TextStyle(
                        color: isSelected
                            ? Theme.of(context).scaffoldBackgroundColor
                            : AppColors.mainColor,
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),

                onSelected: (value) {
                  if (value) {
                    onChanged(currentcategory);
                  }
                },
              );
            },
            itemCount: categories.length,
          ),
        ),
      ],
    );
  }
}
