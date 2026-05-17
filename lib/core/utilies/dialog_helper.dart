import 'package:electronic_store/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class DialogHelper {
  static void showLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          content: SizedBox(
            width: 60,
            height: 60,
            child: const Center(
              child: CircularProgressIndicator(strokeWidth: 3),
            ),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          contentPadding: EdgeInsets.zero,
          constraints: const BoxConstraints(maxWidth: 80, maxHeight: 80),

          alignment: Alignment.center,
        );
      },
    );
  }

  static void showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            "خطأ",
            style: TextStyle(color: AppColors.errorColor),
          ),
          content: Text(message),
          actions: [
            TextButton(
              child: const Text("إغلاق"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  static void hideDialog(BuildContext context) {
    Navigator.of(context, rootNavigator: true).pop();
  }
}
