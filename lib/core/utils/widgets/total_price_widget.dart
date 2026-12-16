import 'package:flutter/material.dart';
import 'package:luxury_fashion_app/core/utils/app_style.dart';

class TotalPriceWidget extends StatelessWidget {
  const TotalPriceWidget({
    super.key,
    required this.productPrice,
    required this.quintity,
  });

  final double productPrice;
  final int quintity;

  @override
  Widget build(BuildContext context) {
    double total = productPrice * quintity;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Row(
        children: [
          Text(
            'EST. TOTAL',
            style: AppStyle.tenorSans14GreyBody.copyWith(letterSpacing: 3),
          ),
          const Spacer(),
          Text(
            '\$${total.toStringAsFixed(2)}',
            style: AppStyle.tenorSans16Orange,
          ),
        ],
      ),
    );
  }
}
