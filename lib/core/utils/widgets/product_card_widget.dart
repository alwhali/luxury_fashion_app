import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:luxury_fashion_app/core/utils/app_color.dart';
import 'package:luxury_fashion_app/core/utils/app_style.dart';
import 'package:luxury_fashion_app/models/product_model.dart';

class ProductCardWidget extends StatelessWidget {
  const ProductCardWidget({super.key, required this._productModel, this.onTap});
  final void Function()? onTap;
  final ProductModel _productModel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            children: [
              Image.asset(_productModel.image),
              Positioned(
                right: 8,
                bottom: 8,
                child: InkWell(
                  onTap: () {},
                  child: Icon(Icons.favorite, color: AppColors.orangeColor),
                ),
              ),
            ],
          ),
          Gap(8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _productModel.name,
                style: AppStyle.tenorSans12White,
                maxLines: 1,
              ),
              Gap(4),
              Text(
                _productModel.description,
                // textWidthBasis: TextWidthBasis.parent,
                style: AppStyle.tenorSans12Grey,
              ),
              Gap(4),
              Text(
                "\$${_productModel.price}",
                // textWidthBasis: TextWidthBasis.parent,
                style: AppStyle.tenorSans12Oringe,
                maxLines: 1,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
