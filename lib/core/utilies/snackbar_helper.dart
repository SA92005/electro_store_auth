import 'package:electronic_store/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class SnackBarHelper {
  static void showSnackBar({
    required BuildContext context,
    required String message,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: AppColors.errorColor),
    );
  }
}
