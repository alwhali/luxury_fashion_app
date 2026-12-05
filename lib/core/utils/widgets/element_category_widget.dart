import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:luxury_fashion_app/core/utils/app_style.dart';

class ElementCategoryWidget extends StatelessWidget {
  const ElementCategoryWidget({
    super.key,
    required this.image,
    required this.category,
  });
  final String image;
  final String category;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 350,
      width: 254,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 300, child: Image.asset(image)),
          Gap(16),
          Text(category.toUpperCase(), style: AppStyle.tenorSans16White),
        ],
      ),
    );
  }
}
