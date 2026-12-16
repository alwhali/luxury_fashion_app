import 'package:flutter/material.dart';
import 'package:luxury_fashion_app/core/utils/app_color.dart';

class CustomCirculeAvatarForIcon extends StatelessWidget {
  const CustomCirculeAvatarForIcon({super.key, required this.icon, this.onTap});
  final IconData icon;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey1Color, width: 0),
          // borderRadius: BorderRadius.circular(50),
          shape: .circle,
        ),
        width: 24,
        height: 24,
        child: Icon(icon, size: 16),
      ),
    );
  }
}
