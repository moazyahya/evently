import 'package:evently/common/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomDropdownBotton<T> extends StatelessWidget {
  const CustomDropdownBotton({
    super.key,
    required this.items,
    required this.onChanged,
    required this.text,
    required this.initialValue,
  });
  final List<DropdownMenuItem<T>> items;
  final void Function(T?) onChanged;
  final String text;
  final T? initialValue;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: [
          Text(
            text,
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 20,
            ),
          ),
          DropdownButtonFormField(
            dropdownColor: Theme.of(context).scaffoldBackgroundColor,
            menuMaxHeight: 300,
            initialValue: initialValue,
            items: items,
            onChanged: onChanged,
            decoration: InputDecoration(
              hoverColor: Colors.transparent,
              suffixIcon: Icon(
                Icons.arrow_drop_down,
                color: AppColors.mainColor,
                size: 30,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: AppColors.mainColor),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: AppColors.mainColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: AppColors.mainColor),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
