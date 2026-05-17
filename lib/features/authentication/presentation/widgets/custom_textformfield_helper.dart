import 'package:electronic_store/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTextformfieldHelper extends StatefulWidget {
  final Widget prefixIcon;
  final String hintText;
  final bool isPassword;
  final String? Function(String?)? validator;
  final TextEditingController controller;

  const CustomTextformfieldHelper({
    super.key,
    required this.prefixIcon,
    required this.controller,
    required this.hintText,
    this.isPassword = false,
    this.validator,
  });

  @override
  State<CustomTextformfieldHelper> createState() =>
      _CustomTextFieldHelperState();
}

class _CustomTextFieldHelperState extends State<CustomTextformfieldHelper> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: widget.controller,
          validator: widget.validator,

          obscureText: widget.isPassword ? _obscureText : false,

          decoration: InputDecoration(
            prefixIcon: widget.prefixIcon,
            hintText: widget.hintText,

            hintStyle: TextStyle(color: AppColors.subTitle),

            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),

            contentPadding: const EdgeInsets.all(15),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.title),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.primary),
            ),

            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.errorColor),
            ),

            suffixIcon: widget.isPassword
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        _obscureText = !_obscureText;
                      });
                    },

                    icon: Icon(
                      _obscureText ? Icons.visibility_off : Icons.visibility,
                    ),
                  )
                : null,
          ),
        ),

        const SizedBox(height: 5),
      ],
    );
  }
}
