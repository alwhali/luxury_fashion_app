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
import 'package:luxury_fashion_app/screens/add_shipping_adress_screen/ui/add_shipping_adress_screen.dart';
import 'package:luxury_fashion_app/screens/checkout3_screen/ui/checkout3_screen.dart';
import 'package:luxury_fashion_app/screens/checkout_screen/ui/checkout_screen.dart';
import 'package:luxury_fashion_app/screens/payment_method/ui/payment_method.dart';

class Checkout2Screen extends StatefulWidget {
  const Checkout2Screen({
    super.key,
    required this.product,
    required this.quintity,
  });
  final ProductModel product;
  final int quintity;

  @override
  State<Checkout2Screen> createState() => _Checkout2ScreenState();
}

class _Checkout2ScreenState extends State<Checkout2Screen> {
  var _savedAddress;

  void _openAddAdressScreen({context}) async {
    AddressModel? addressData = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddShippingAdressScreen()),
    );

    if (addressData != null) {
      setState(() {
        _savedAddress = addressData;
      });
    }
  }

  void _updateAddAdressScreen({context, AddressModel? addressModel}) async {
    AddressModel? newAddressData = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            AddShippingAdressScreen(addressModel: addressModel),
      ),
    );

    if (newAddressData != null) {
      setState(() {
        _savedAddress = newAddressData;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: const CustomAppBar(isBlack: false),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: SizedBox(
                height: 127,
                child: Column(
                  children: [
                    // ---------- Order Total ----------
                    TotalPriceWidget(
                      productPrice: double.parse(widget.product.price),
                      quintity: widget.quintity,
                    ),

                    // ---------- Place Order button ----------
                    CustomButton(
                      width: screenSize.width,
                      text: 'Place order',
                      icon: SvgPicture.asset(
                        'assets/svgs/shopping bag.svg',
                        width: 20,
                        height: 20,
                        color: AppColors.whiteColor,
                      ),
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Checkout3Screen(
                            product: widget.product,
                            quintity: widget.quintity,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SingleChildScrollView(
              child: SizedBox(
                height: screenSize.height,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Gap(34),
                    CustomHeaderOfBodyWidget(title: "Checkout"),
                    const Gap(20),
                    // ---------- Shipping Address section ----------
                    SectionLabelWidget(text: 'Shipping adress'),
                    const Gap(10),
                    Padding(
                      padding: const EdgeInsets.only(left: 32.0, right: 32),
                      child: _savedAddress != null
                          ? ClientAdressWidget(
                              addressModel: _savedAddress!,
                              onTap: () {
                                _updateAddAdressScreen(
                                  context: context,
                                  addressModel: _savedAddress,
                                );
                              },
                            )
                          : Container(),
                    ),
                    const Gap(24),
                    CustomPillWidget(
                      leading: 'Add shipping adress',
                      trailing: Icon(
                        Icons.add,
                        size: 24,
                        color: AppColors.greyLabelColor,
                      ),

                      onTap: () {
                        _openAddAdressScreen(context: context);
                      },
                    ),
                    const Gap(54),
                    // ---------- Shipping Method section ----------
                    SectionLabelWidget(text: 'Shipping Method'),
                    const Gap(10),
                    CustomPillWidget(
                      leading: 'Pickup at store',
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Free', style: AppStyle.tenorSans14GreyLabel),
                          const Gap(8),
                          Icon(
                            Icons.arrow_forward_ios,
                            size: 18,
                            color: AppColors.greyLabelColor,
                          ),
                        ],
                      ),
                    ),
                    const Gap(54),
                    // ---------- Payment Method section ----------
                    SectionLabelWidget(text: 'Payment method'),
                    const Gap(10),
                    CustomPillWidget(
                      leading: 'select payment method',
                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        size: 18,
                        color: AppColors.greyLabelColor,
                      ),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PaymentMethod(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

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

class CustomPillWidget extends StatelessWidget {
  const CustomPillWidget({
    super.key,
    required this.leading,
    required this.trailing,
    this.onTap,
  });

  final String leading;
  final Widget trailing;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          decoration: BoxDecoration(
            color: AppColors.inputBgColor,
            borderRadius: BorderRadius.circular(44),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(leading, style: AppStyle.tenorSans16GreyLabel),
              trailing,
            ],
          ),
        ),
      ),
    );
  }
}
