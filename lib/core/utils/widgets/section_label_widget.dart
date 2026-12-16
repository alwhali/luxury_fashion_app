import 'package:flutter/material.dart';
import 'package:luxury_fashion_app/core/utils/app_style.dart';

class SectionLabelWidget extends StatelessWidget {
  const new({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Text(text.toUpperCase(), style: AppStyle.tenorSans14Placeholder),
    );
  }
}
