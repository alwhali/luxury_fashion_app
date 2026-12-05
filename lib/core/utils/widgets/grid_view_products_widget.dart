import 'package:flutter/material.dart';
import 'package:luxury_fashion_app/core/utils/widgets/product_card_widget.dart';
import 'package:luxury_fashion_app/models/product_model.dart';
import 'package:luxury_fashion_app/screens/home_screen.dart';

class GridViewOfProductsWidget extends StatelessWidget {
  const GridViewOfProductsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      scrollDirection: Axis.vertical,

      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.57,
      ),
      itemCount: 8,

      itemBuilder: (context, index) {
        return ProductCardWidget(productModel: ProductModel.products[index]);
      },
    );
  }
}
