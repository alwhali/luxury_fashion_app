import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:luxury_fashion_app/core/utils/app_color.dart';
import 'package:luxury_fashion_app/core/utils/app_style.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_appbar.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_button.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_line_widget.dart';
import 'package:luxury_fashion_app/models/product_model.dart';
import 'package:luxury_fashion_app/screens/product_details/logic/provider.dart';
import 'package:provider/provider.dart';

/// Implementation of the Figma frame "Checkout1" (node id 835:3066,
/// page "Open Fashion Screen", 375x797) inside the existing target file
/// `lib/screens/product_details.dart`.
class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required this._productModel});
  final ProductModel _productModel;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  @override
  Widget build(BuildContext context) {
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
              CustomHeaderOfBodyWidget(),
              const Gap(20),

              // ---------- Cart item ----------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: SizedBox(
                  width: 313,
                  height: 134,
                  child: ProductCardCheckoutWidget(
                    product: widget._productModel,
                  ),
                ),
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
              TotalPriceWidget(productModel: widget._productModel),

              // ---------- Checkout button ----------
              CustomButton(
                text: 'Checkout',
                icon: SvgPicture.asset(
                  'assets/svgs/shopping bag.svg',
                  width: 20,
                  height: 20,
                  color: AppColors.whiteColor,
                ),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TotalPriceWidget extends StatelessWidget {
  const new({super.key, required this._productModel});

  final ProductModel _productModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Row(
        children: [
          Text(
            'EST. TOTAL',
            style: AppStyle.tenorSans14GreyBody.copyWith(letterSpacing: 3),
          ),
          const Spacer(),
          Consumer<Counter>(
            builder: (BuildContext context, provider, Widget? child) {
              int count = provider.count;
              double price = double.parse(_productModel.price);
              double total = count * price;
              return Text(
                '\$${total.toStringAsFixed(2)}',
                style: AppStyle.tenorSans16Orange,
              );
            },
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
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100,
          height: 133,
          child: Image.asset(product.image, fit: BoxFit.cover),
        ),
        const Gap(10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                product.name,
                style: AppStyle.tenorSans14Black.copyWith(letterSpacing: 2),
              ),
              const Gap(2),
              Text(product.description, style: AppStyle.tenorSans12DarkGrey),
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
    );
  }
}

class CustomHeaderOfBodyWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ---------- Title ----------
        Center(
          child: Text(
            'CHECKOUT',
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

class CustomAddRmoveProductWidget extends StatefulWidget {
  const new({super.key});

  @override
  State<CustomAddRmoveProductWidget> createState() =>
      _CustomAddRmoveProductWidgetState();
}

class _CustomAddRmoveProductWidgetState
    extends State<CustomAddRmoveProductWidget> {
  @override
  Widget build(BuildContext context) {
    final myProvider = context.read<Counter>();
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomCirculeAvatarForIcon(
          icon: Icons.add,
          onTap: () {
            setState(() {
              myProvider.increment();
            });
          },
        ),
        const Gap(12),
        Text(myProvider.count.toString(), style: AppStyle.tenorSans14Black),
        const Gap(12),
        CustomCirculeAvatarForIcon(
          icon: Icons.remove,
          onTap: () {
            setState(() {
              if (myProvider.count > 1) {
                myProvider.decrement();
              }
            });
          },
        ),
      ],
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
          border: Border.all(color: AppColors.blackColor, width: 0.08),
          borderRadius: BorderRadius.circular(50),
        ),
        width: 22,
        height: 22,
        child: Icon(icon, size: 16),
      ),
    );
  }
}
