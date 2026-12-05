import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:luxury_fashion_app/core/utils/app_color.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key, this.isBlack = true});
  final bool isBlack;

  @override
  Widget build(BuildContext context) {
    Color myBackgroundColor = isBlack
        ? AppColors.blackColor
        : AppColors.whiteColor;
    Color myForegroundColor = isBlack
        ? AppColors.whiteColor
        : AppColors.blackColor;
    return AppBar(
      backgroundColor: myBackgroundColor,
      foregroundColor: myForegroundColor,
      // leadingWidth: 0,
      leadingWidth: 26 + 16,
      leading: Row(
        children: [
          Gap(16),
          SvgPicture.asset(
            "assest/svgs/Menu.svg",
            height: 26,
            width: 26,
            color: myForegroundColor,
          ),
        ],
      ),
      centerTitle: true,
      title: SvgPicture.asset(
        "assest/logo/Logo.svg",
        height: 26,
        width: 26,
        color: myForegroundColor,
      ),
      actions: [
        SvgPicture.asset(
          "assest/svgs/Search.svg",
          height: 26,
          width: 26,
          color: myForegroundColor,
        ),

        Gap(16),
        SvgPicture.asset(
          "assest/svgs/shopping bag.svg",
          height: 26,
          width: 26,
          color: myForegroundColor,
        ),
        Gap(16),
      ],
    );
  }

  @override
  // Size get preferredSize =>const Size(double.infinity, 60);
  Size get preferredSize => const Size.fromHeight(60);
}
