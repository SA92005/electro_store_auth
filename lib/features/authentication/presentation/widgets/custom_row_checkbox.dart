import 'package:electronic_store/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomRowCheckbox extends StatelessWidget {
  final bool fs;
  final void Function(bool?)? onChanged;
  const CustomRowCheckbox({super.key, required this.fs, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        RichText(
          text: TextSpan(
            text: 'أوافق على ',
            style: TextStyle(color: AppColors.title),
            children: [
              TextSpan(
                text: 'الشروط والأحكام',
                style: TextStyle(
                  color: AppColors.primary,
                  decoration: TextDecoration.underline,
                ),
                children: [
                  TextSpan(
                    text: ' و',
                    style: TextStyle(color: AppColors.title),
                  ),
                  TextSpan(
                    text: 'سياسة الخصوصية',
                    style: TextStyle(
                      color: AppColors.primary,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Checkbox(value: fs, onChanged: onChanged),
      ],
    );
  }
}
