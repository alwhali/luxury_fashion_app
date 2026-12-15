import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:luxury_fashion_app/core/utils/app_style.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_line_widget.dart';

class CustomHeaderOfBodyWidget extends StatelessWidget {
  const new({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ---------- Title ----------
        Center(
          child: Text(
            title.toUpperCase(),
            style: AppStyle.tenorSans18Black,
            textAlign: TextAlign.center,
          ),
        ),
        const Gap(6),
        // ---------- Step indicator ----------
        const Center(child: CustomLineWidget(isblack: true)),
      ],
    );
  }
}
