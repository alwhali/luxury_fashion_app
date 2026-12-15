import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:luxury_fashion_app/core/utils/app_color.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.icon,
    required this.onPressed,
    required this.width,
  });

  final double width;
  final String text;
  final Widget? icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      width: width,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          color: AppColors.pureBlackColor,
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[icon!, const Gap(12)],
              Text(
                text.toUpperCase(),
                style: TextStyle(
                  fontFamily: 'Tenor Sans',
                  fontSize: 16,
                  fontWeight: FontWeight(400),
                  color: AppColors.whiteColor,
                  letterSpacing: 0.16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
