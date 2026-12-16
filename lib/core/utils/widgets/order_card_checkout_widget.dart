import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:luxury_fashion_app/core/utils/app_style.dart';
import 'package:luxury_fashion_app/models/product_model.dart';

class OrderCardCheckoutWidget extends StatelessWidget {
  const OrderCardCheckoutWidget({
    super.key,
    required this.product,
    required this.quintity,
  });
  final ProductModel product;
  final quintity;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 313,
      height: 134,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            height: 133,
            child: Image.asset(product.image, fit: BoxFit.cover),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 1,
                  style: AppStyle.tenorSans14Black.copyWith(letterSpacing: 2),
                ),
                const Gap(2),
                Text(
                  product.description,
                  maxLines: 1,
                  style: AppStyle.tenorSans12DarkGrey,
                ),
                const Gap(20),
                // CustomAddRmoveProductWidget(),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Quintity : $quintity',
                    style: AppStyle.tenorSans15Orange,
                  ),
                ),
                const Spacer(),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '\$${product.price}',
                    style: AppStyle.tenorSans15Orange,
                  ),
                ),
                Gap(16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
