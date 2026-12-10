import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:luxury_fashion_app/core/utils/app_color.dart';
import 'package:luxury_fashion_app/core/utils/app_style.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_appbar.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_button.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_input_field.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_line_widget.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: const CustomAppBar(isBlack: false),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Gap(34),
                    Center(
                      child: Text(
                        'Add shipping adress',
                        style: AppStyle.tenorSans18Black,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const Gap(8),

                    Center(child: CustomLineWidget(isblack: true)),
                    const Gap(26),
                    Row(
                      children: [
                        SizedBox(
                          width: 155,
                          child: CustomInputField(hint: 'First name'),
                        ),
                        const Gap(23),
                        SizedBox(
                          width: 161,
                          child: CustomInputField(hint: 'Last name'),
                        ),
                      ],
                    ),
                    const Gap(20),
                    CustomInputField(hint: 'Adress'),
                    const Gap(20),
                    CustomInputField(hint: 'City'),
                    const Gap(20),
                    Row(
                      children: [
                        SizedBox(
                          width: 155,
                          child: CustomInputField(hint: 'State'),
                        ),
                        const Gap(23),
                        SizedBox(
                          width: 161,
                          child: CustomInputField(hint: 'ZIP code'),
                        ),
                      ],
                    ),
                    const Gap(20),
                    CustomInputField(hint: 'Phone number'),
                  ],
                ),
              ),
            ),
            CustomButton(
              text: 'Add now',
              icon: SvgPicture.asset(
                'assets/svgs/plus_icon.svg',
                width: 20,
                height: 20,
                color: AppColors.whiteColor,
              ),
              onPressed: () {},
            ),
            // const Gap(16),
          ],
        ),
      ),
    );
  }
}
