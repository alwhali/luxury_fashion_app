import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:luxury_fashion_app/core/utils/app_color.dart';

class CustomLineWidget extends StatelessWidget {
  const CustomLineWidget({super.key, this.isblack = false});
  final bool isblack;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      "assest/svgs/line.svg",
      height: 14,

      color: !isblack ? AppColors.grey1Color : AppColors.blackColor,
    );
  }
}
