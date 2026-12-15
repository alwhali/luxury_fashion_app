import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:luxury_fashion_app/core/utils/app_color.dart';
import 'package:luxury_fashion_app/core/utils/app_style.dart';
import 'package:luxury_fashion_app/core/utils/widgets/client_adress-widget.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_appbar.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_button.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_header_of_body.dart';
import 'package:luxury_fashion_app/models/address_model.dart';
import 'package:luxury_fashion_app/models/product_model.dart';
import 'package:luxury_fashion_app/screens/checkout_screen/ui/checkout_screen.dart';

class Checkout3Screen extends StatelessWidget {
  Checkout3Screen({super.key, required this.product, required this.quintity});
  final ProductModel product;
  final int quintity;
  final data = {
    'first_Name': "Iris ",
    'last_Name': "Watson",
    'adress': "NH 11523",
    'city': "Roseville",
    'state': "Ullamcorper. Street",
    'zipCode': "606-3727",
    'phone': "(786) 713-8616",
  };

  @override
  Widget build(BuildContext context) {
    AddressModel addressModel = AddressModel.fromMap(data);

    final screenSize = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: CustomAppBar(isBlack: false),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              bottom: 0,
              right: 0,
              left: 0,
              child: Column(
                children: [
                  TotalPriceWidget(
                    productPrice: double.parse(product.price),
                    quintity: quintity,
                  ),
                  CustomButton(
                    width: screenSize.width,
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
            SizedBox(
              height: screenSize.height,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(34),
                  CustomHeaderOfBodyWidget(title: "CHECKOUT"),
                  const Gap(20),
                  // clientCardInfoWidget(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32.0),
                    child: ClientAdressWidget(addressModel: addressModel),
                  ),
                  const Gap(24),
                  CustomDividerWidget(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 24.0,
                      horizontal: 32,
                    ),
                    child: SizedBox(
                      width: screenSize.width,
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
                  CustomDividerWidget(),
                  const Gap(24),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: OrderCardCheckoutWidget(
                      product: product,
                      quintity: quintity,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
