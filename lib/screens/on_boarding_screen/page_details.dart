import 'package:evently/common/app_assets.dart';
import 'package:evently/common/theme/app_colors.dart';
import 'package:flutter/material.dart';

class PageDetails extends StatelessWidget {
  const PageDetails({
    required this.height,
    required this.image,
    super.key,
    required this.text1,
    required this.text2,
  });
  final double height;
  final String image;
  final String text1;
  final String text2;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: height,
        children: [
          Image.asset(AppAssets.eventlyHeader, width: 159, height: 50),
          Image.asset(image),
          Row(
            children: [
              Text(
                text1,
                style: TextStyle(
                  color: AppColors.mainColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Text(text2, style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
        ],
      ),
    );
  }
}
