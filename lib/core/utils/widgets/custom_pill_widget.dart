import 'package:flutter/material.dart';
import 'package:luxury_fashion_app/core/utils/app_color.dart';
import 'package:luxury_fashion_app/core/utils/app_style.dart';

class CustomPillWidget extends StatelessWidget {
  const CustomPillWidget({
    super.key,
    required this.leading,
    required this.trailing,
    this.onTap,
  });

  final String leading;
  final Widget trailing;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          decoration: BoxDecoration(
            color: AppColors.inputBgColor,
            borderRadius: BorderRadius.circular(44),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(leading, style: AppStyle.tenorSans16GreyLabel),
              trailing,
            ],
          ),
        ),
      ),
    );
  }
}
