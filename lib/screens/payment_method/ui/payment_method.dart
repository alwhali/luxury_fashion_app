import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:luxury_fashion_app/core/utils/app_color.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_appbar.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_button.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_credit_card_widget.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_header_of_body.dart';

class PaymentMethod extends StatefulWidget {
  const new({super.key});

  @override
  State<PaymentMethod> createState() => _PaymentMethodState();
}

class _PaymentMethodState extends State<PaymentMethod> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: AppColors.whiteColor,

      appBar: CustomAppBar(isBlack: false),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: CustomButton(
                width: screenSize.width,
                text: "Add Card",
                onPressed: () {},
              ),
            ),
            SingleChildScrollView(
              child: SizedBox(
                height: screenSize.height,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Gap(34),
                    CustomHeaderOfBodyWidget(title: "Payment method"),
                    const Gap(8),
                    // CustomCreditCardWidget(
                    //   formKey: formKey,
                    //   autovalidateMode: .disabled,
                    // ),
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
