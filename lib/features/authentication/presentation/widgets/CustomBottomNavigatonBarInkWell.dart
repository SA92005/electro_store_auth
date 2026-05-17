import 'package:electronic_store/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomBottomNavigatonBarInkWell extends StatelessWidget {
  String text1;

  String text2;
  void Function()? onTap;

  CustomBottomNavigatonBarInkWell({
    super.key,
    required this.text1,
    required this.text2,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: InkWell(
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 10,
          children: [
            Text(
              text2,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.primary,
              ),
            ),
            Text(
              text1,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.subTitle,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
