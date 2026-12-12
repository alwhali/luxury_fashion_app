import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:luxury_fashion_app/core/utils/app_color.dart';
import 'package:luxury_fashion_app/core/utils/app_style.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_add_remove_product.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_appbar.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_button.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_header_of_body.dart';
import 'package:luxury_fashion_app/models/product_model.dart';
import 'package:luxury_fashion_app/screens/place_order/ui/place_order.dart';
import 'package:luxury_fashion_app/screens/product_details/logic/provider.dart';
import 'package:provider/provider.dart';

/// Implementation of the Figma frame "Checkout1" (node id 835:3066,
/// page "Open Fashion Screen", 375x797) inside the existing target file
/// `lib/screens/product_details.dart`.
class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required this.productModel});
  final ProductModel productModel;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    // final myProvider =Provider.of<Counter>(context);
    // final myProvider = context.read<Counter>();
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: CustomAppBar(isBlack: false),
      body: ChangeNotifierProvider(
        create: (BuildContext context) => Counter(),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(34),
              CustomHeaderOfBodyWidget(Title: 'CHECKOUT'),
              const Gap(20),

              // ---------- Cart item ----------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: ProductCardCheckoutWidget(product: widget.productModel),
              ),
              const Gap(16),
              // ---------- Divider ----------
              CustomDividerWidget(),
              const Gap(6),
              // ---------- Promo row ----------
              Padding(
                padding: const EdgeInsets.only(
                  left: 34,
                  right: 34,
                  top: 4,
                  bottom: 4,
                ),
                child: PromoRowWidget(),
              ),
              const Gap(6),
              // ---------- Divider ----------
              CustomDividerWidget(),
              const Gap(10),
              // ---------- Delivery row ----------
              Padding(
                padding: const EdgeInsets.only(
                  left: 34,
                  right: 48,
                  top: 4,
                  bottom: 4,
                ),
                child: DeliveryRowWidget(),
              ),
              const Gap(6),
              // ---------- Divider ----------
              CustomDividerWidget(),
              const Spacer(),
              // ---------- Est. Total ----------
              Consumer<Counter>(
                builder:
                    (
                      BuildContext context,
                      Counter counterProvider,
                      Widget? child,
                    ) {
                      return TotalPriceWidget(
                        productPrice: double.parse(widget.productModel.price),
                        quintity: counterProvider.quitity,
                      );
                    },
              ),

              // ---------- Checkout button ----------
              Consumer<Counter>(
                builder:
                    (
                      BuildContext context,
                      Counter counterProvider,
                      Widget? child,
                    ) {
                      return CustomButton(
                        text: 'Checkout',
                        icon: SvgPicture.asset(
                          'assets/svgs/shopping bag.svg',
                          width: 20,
                          height: 20,
                          color: AppColors.whiteColor,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PlaceOrder(
                                product: widget.productModel,
                                quintity: counterProvider.quitity,
                              ),
                            ),
                          );
                        },
                      );
                    },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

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

class DeliveryRowWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          'assets/svgs/door-to-door-delivery.svg',
          width: 24,
          height: 24,
          color: AppColors.greyBodyColor,
        ),
        const Gap(10),
        Text('Delivery', style: AppStyle.tenorSans14GreyBody),
        const Spacer(),
        Text('Free', style: AppStyle.tenorSans14GreyLabel),
      ],
    );
  }
}

class PromoRowWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          'assets/svgs/voucher.svg',
          width: 24,
          height: 24,
          color: AppColors.greyBodyColor,
        ),
        const Gap(10),
        Text('Add promo code', style: AppStyle.tenorSans14GreyBody),
      ],
    );
  }
}

class CustomDividerWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: SizedBox(
        width: double.infinity,
        child: Divider(
          height: 1,
          thickness: 1,
          color: AppColors.lightGreyColor,
        ),
      ),
    );
  }
}

class ProductCardCheckoutWidget extends StatelessWidget {
  const new({super.key, required this.product});
  final ProductModel product;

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
                const Gap(10),
                CustomAddRmoveProductWidget(),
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

class CustomCirculeAvatarForIcon extends StatelessWidget {
  const CustomCirculeAvatarForIcon({super.key, required this.icon, this.onTap});
  final IconData icon;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey1Color, width: 0),
          // borderRadius: BorderRadius.circular(50),
          shape: .circle,
        ),
        width: 24,
        height: 24,
        child: Icon(icon, size: 16),
      ),
    );
  }
}
