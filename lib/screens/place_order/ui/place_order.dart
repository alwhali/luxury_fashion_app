import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:luxury_fashion_app/core/utils/app_color.dart';
import 'package:luxury_fashion_app/core/utils/app_style.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_appbar.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_button.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_header_of_body.dart';
import 'package:luxury_fashion_app/models/product_model.dart';
import 'package:luxury_fashion_app/screens/product_details/logic/provider.dart';
import 'package:luxury_fashion_app/screens/product_details/ui/product_details.dart';
import 'package:provider/provider.dart';

class PlaceOrder extends StatelessWidget {
  PlaceOrder({super.key, required this.product, required this.quintity});
  final ProductModel product;
  final int quintity;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: CustomAppBar(isBlack: false),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Gap(34),
            CustomHeaderOfBodyWidget(Title: "CHECKOUT"),
            const Gap(20),
            // clientCardInfoWidget(),
            Center(
              child: SizedBox(
                width: 312,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text("Iris Watson", style: AppStyle.tenorSans16Balck),
                    Gap(8),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        SizedBox(
                          width: 200,
                          child: Text(
                            "606-3727 Ullamcorper. Street Roseville NH 11523",
                            maxLines: 2,
                            style: AppStyle.tenorSans12DarkGrey,
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios_sharp,
                          size: 16,
                          color: AppColors.grey1Color,
                        ),
                      ],
                    ),
                    Gap(8),

                    Text("(786) 713-8616", style: AppStyle.tenorSans12DarkGrey),
                  ],
                ),
              ),
            ),
            const Gap(24),
            CustomDividerWidget(),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24.0),
                child: SizedBox(
                  width: 312,
                  child: Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      SvgPicture.asset("assets/svgs/MasterCard.svg"),
                      Text(
                        "Master Card ending  ••••89",
                        style: AppStyle.tenorSans14Black,
                      ),
                      Icon(
                        Icons.arrow_forward_ios_sharp,
                        size: 16,
                        color: AppColors.grey1Color,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            CustomDividerWidget(),
            const Gap(24),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: OrderCardCheckoutWidget(
                product: product,
                quintity: quintity,
              ),
            ),
            Spacer(),
            TotalPriceWidget(
              productPrice: double.parse(product.price),
              quintity: quintity,
            ),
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
    );
  }
}
