import 'package:electronic_store/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomMaterialButton extends StatelessWidget {
  String title;
  void Function()? onPressed;
  CustomMaterialButton({super.key, required this.title, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      onPressed: onPressed,
      color: AppColors.primary,
      minWidth: double.infinity,
      height: 50,
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
      ),
    );
  }
}
