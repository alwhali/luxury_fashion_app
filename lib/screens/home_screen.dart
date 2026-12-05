import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:luxury_fashion_app/core/utils/app_color.dart';
import 'package:luxury_fashion_app/core/utils/app_style.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_appbar.dart';
import 'package:luxury_fashion_app/core/utils/widgets/custom_line_widget.dart';
import 'package:luxury_fashion_app/core/utils/widgets/sliver_grid_products_widget.dart';
import 'package:luxury_fashion_app/core/utils/widgets/sliver_list_category_widget.dart';
import 'package:luxury_fashion_app/models/category_model.dart';
import 'package:luxury_fashion_app/models/product_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      appBar: CustomAppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
          child: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Stack(
                  alignment: AlignmentGeometry.center,

                  children: [
                    SvgPicture.asset(
                      "assest/svgs/10.svg",
                      color: AppColors.grey2Color,
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("October", style: AppStyle.abhayaLibre38),
                        Gap(0),
                        Text("Collection", style: AppStyle.tenorSans24Grey),
                      ],
                    ),
                  ],
                ),
              ),
              CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 120.0, bottom: 16),
                      child: Stack(
                        alignment: AlignmentGeometry.topCenter,

                        children: [
                          // cover image and number 10 above it
                          Stack(
                            children: [
                              Image.asset("assest/cover/image 20.png"),
                              Positioned(
                                bottom: 16,
                                right: -10,
                                child: SvgPicture.asset(
                                  "assest/svgs/102.svg",

                                  color: AppColors.grey3Color,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  //gird of products
                  SliverGridProductsWidget(products: ProductModel.products),
                  // You may also like text and custom line under it
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 32.0),
                      child: Column(
                        children: [
                          Text(
                            textAlign: TextAlign.center,
                            "You may also like".toUpperCase(),
                            style: AppStyle.tenorSans18white,
                          ),
                          Gap(12),
                          CustomLineWidget(isblack: false),
                        ],
                      ),
                    ),
                  ),
                  // list of category
                  SliverListCategoryWidget(
                    categorys: CategoryModel.categorys.reversed.toList(),
                  ),
                  //box of social media acounts and the rest info
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 38),
                      child: Container(
                        height: 340,
                        width: double.infinity,
                        color: AppColors.whiteColor,
                        child: Column(
                          children: [
                            Gap(32),

                            // group of social media accounts
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  "assest/svgs/tweter.svg",
                                  color: AppColors.grey3Color,
                                ),
                                Gap(40),
                                SvgPicture.asset(
                                  "assest/svgs/instagram.svg",
                                  color: AppColors.grey3Color,
                                ),
                                Gap(40),
                                SvgPicture.asset(
                                  "assest/svgs/youtube.svg",
                                  color: AppColors.grey3Color,
                                ),
                              ],
                            ),
                            Gap(24),
                            CustomLineWidget(isblack: true),
                            Gap(24),
                            //information email ,phone , and work times
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "support@openui.design",
                                  style: AppStyle.tenorSans16Grey,
                                ),
                                Gap(8),
                                Text(
                                  "+60 825 876",
                                  style: AppStyle.tenorSans16Grey,
                                ),
                                Gap(8),
                                Text(
                                  "08:00 - 22:00 - Everyday",
                                  style: AppStyle.tenorSans16Grey,
                                ),
                              ],
                            ),
                            Gap(24),

                            CustomLineWidget(isblack: true),
                            Gap(24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("About", style: AppStyle.tenorSans18Black),
                                Gap(40),
                                Text(
                                  "Contact",
                                  style: AppStyle.tenorSans18Black,
                                ),
                                Gap(40),
                                Text("Blog", style: AppStyle.tenorSans18Black),
                              ],
                            ),
                            Gap(16),
                            Expanded(
                              child: Container(
                                // height: ,
                                width: double.infinity,
                                color: Color(0xffFAFAFA),
                                child: Center(
                                  child: Text(
                                    "Copyright© OpenUI All Rights Reserved.",

                                    style: AppStyle.tenorSans12Grey,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
