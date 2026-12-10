import 'package:flutter/material.dart';
import 'package:luxury_fashion_app/core/utils/app_color.dart';
import 'package:luxury_fashion_app/core/utils/app_style.dart';

class CustomInputField extends StatelessWidget {
  const CustomInputField({super.key, required this.hint, this.width});

  final String hint;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: width,
      child: TextField(
        style: TextStyle(
          fontFamily: 'Tenor Sans',
          fontSize: 15,
          color: AppColors.pureBlackColor,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: AppStyle.tenorSans15Grey,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
          border: UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.lightGreyColor),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.lightGreyColor),
          ),
        ),
      ),
    );
  }
}
