import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:luxury_fashion_app/core/utils/app_color.dart';
import 'package:luxury_fashion_app/core/utils/app_style.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_line_widget.dart';

class SuccessPaymentDialog extends StatelessWidget {
  const SuccessPaymentDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.all(20),
      child: Container(
        height: 475,
        width: 343,
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(0),
        ),
        child: Stack(
          children: [
            // Close icon - top right
            Positioned(
              top: 8,
              right: 8,
              child: SizedBox(
                width: 24,
                height: 24,
                child: SvgPicture.asset('assets/svgs/close.svg'),
              ),
            ),

            // Decorative vectors (background layer)
            //true sign and tow stars around it
            Positioned(
              left: 148.5,
              top: 107.3,
              child: SizedBox(
                width: 46,
                height: 46,
                child: SvgPicture.asset('assets/svgs/vector_decorative_1.svg'),
              ),
            ),
            Positioned(
              left: 191.3,
              top: 91.3,
              child: SizedBox(
                width: 16.77,
                height: 18.92,
                child: SvgPicture.asset(
                  'assets/svgs/vector_decorative_2.svg',
                  color: AppColors.lightGreyColor,
                ),
              ),
            ),
            Positioned(
              left: 135.8,
              top: 108.6,
              child: SizedBox(
                width: 9.95,
                height: 11.22,
                child: SvgPicture.asset(
                  'assets/svgs/vector_decorative_3.svg',
                  color: AppColors.lightGreyColor,
                ),
              ),
            ),

            // Title
            Positioned(
              left: 52.5,
              top: 23.22,
              child: Text(
                'Payment success',
                style: AppStyle.tenorSans18Black.copyWith(
                  letterSpacing: 4,
                  height: 40 / 18,
                ),
              ),
            ),

            // Body message
            Positioned(
              left: 56.5,
              top: 192.5,
              width: 230,
              child: Text(
                'Your payment was success',
                style: AppStyle.tenorSans18Body,
                textAlign: TextAlign.center,
              ),
            ),

            // Payment ID row
            Positioned(
              left: 95.2,
              top: 218.27,
              width: 152.6,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Payment ID',
                        style: AppStyle.tenorSans15GreyLabel.copyWith(
                          height: 24 / 15,
                        ),
                      ),
                      Text(
                        '15263541',
                        style: AppStyle.tenorSans15GreyBody.copyWith(
                          height: 24 / 15,
                        ),
                      ),
                    ],
                  ),
                  Gap(16),
                  CustomLineWidget(),
                ],
              ),
            ),

            // Section text
            Positioned(
              left: 88.5,
              top: 289.0,
              width: 167,
              child: Text(
                'Rate your purchase',
                style: AppStyle.tenorSans18Body,
                textAlign: TextAlign.center,
              ),
            ),

            // Emoji row - Happy, In Love, Disappointed
            Positioned(
              left: 89.4,
              top: 319.9,
              width: 160,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 40,
                    height: 40,
                    child: SvgPicture.asset(
                      'assets/svgs/emoji_disappointed.svg',
                      color: AppColors.lightGreyColor,
                    ),
                  ),
                  SizedBox(
                    width: 40,
                    height: 40,
                    child: SvgPicture.asset(
                      'assets/svgs/emoji_happy.svg',
                      color: AppColors.lightGreyColor,
                    ),
                  ),
                  SizedBox(
                    width: 40,
                    height: 40,
                    child: SvgPicture.asset(
                      'assets/svgs/emoji_in_love.svg',
                      color: AppColors.lightGreyColor,
                    ),
                  ),
                ],
              ),
            ),

            // Submit button (filled black)
            Positioned(
              left: 14.3,
              top: 398,
              width: 132,
              height: 48,
              child: InkWell(
                onTap: () {},
                child: Container(
                  color: AppColors.pureBlackColor,
                  alignment: Alignment.center,
                  child: Text(
                    'Submit',
                    style: AppStyle.tenorSans16Cream.copyWith(letterSpacing: 4),
                  ),
                ),
              ),
            ),

            // Back to home button (outlined)
            Positioned(
              left: 154.9,
              top: 398,
              width: 166,
              height: 48,
              child: InkWell(
                onTap: () {},
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.borderColor),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'Back to home',
                    style: AppStyle.tenorSans16Black.copyWith(letterSpacing: 4),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
