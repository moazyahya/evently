import 'package:evently/common/theme/app_colors.dart';
import 'package:flutter/material.dart';

class SnakebarHelper {
  static showErrorSnakeBar(String errorMessage, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          spacing: 20,
          children: [
            Icon(Icons.error_outline, color: Colors.white),
            Text(
              errorMessage,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        backgroundColor: AppColors.errorColor.withValues(alpha: 0.7),
      ),
    );
  }

  static showSuccessSnakeBar(String Message, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          spacing: 20,
          children: [
            Icon(Icons.check_circle_outline, color: Colors.white),
            Text(
              Message,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.green.withValues(alpha: 0.7),
      ),
    );
  }
}
