import 'package:flutter/material.dart';
import 'package:luxury_fashion_app/core/utils/widgets/product_card_widget.dart';
import 'package:luxury_fashion_app/models/product_model.dart';
import 'package:luxury_fashion_app/screens/checkout_screen/ui/checkout_screen.dart';

class SliverGridProductsWidget extends StatelessWidget {
  const SliverGridProductsWidget({super.key, required this.products});
  final List<ProductModel> products;

  @override
  Widget build(BuildContext context) {
    return SliverGrid(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.57,
      ),

      delegate: SliverChildBuilderDelegate((context, index) {
        return ProductCardWidget(
          productModel: products[index],
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  CheckoutScreen(productModel: products[index]),
            ),
          ),
        );
      }, childCount: products.length),
    );
  }
}
