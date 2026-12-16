import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:luxury_fashion_app/core/utils/app_color.dart';

class AppStyle {
  static TextStyle tenorSans12Grey = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 12,
    // height: 18,
    color: const Color(0xFF9E9E9E),
  );
  static TextStyle tenorSans12White = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 12,
    // height: 18,
    color: const Color(0xffffffff),
  );
  static TextStyle tenorSans12Oringe = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 12,
    // height: 18,
    color: AppColors.orangeColor,
  );
  static TextStyle tenorSans24Grey = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 24,
    letterSpacing: 2,
    // height: 18,
    color: const Color(0xFF9E9E9E),
  );
  static TextStyle tenorSans16White = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 16,
    letterSpacing: 2,
    // height: 18,
    color: const Color(0xffffffff),
  );
  static TextStyle tenorSans16Grey = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 16,
    letterSpacing: 2,
    // height: 18,
    color: const Color(0xFF9E9E9E),
  );
  static TextStyle tenorSans16Balck = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 16,
    letterSpacing: 2,
    // height: 18,
    color: Colors.black,
  );
  static TextStyle tenorSans18Balck = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 18,
    letterSpacing: 2,
    // height: 18,
    color: Colors.black,
  );
  static TextStyle tenorSans15Grey = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 15,
    color: const Color(0xFF9E9E9E),
  );
  static TextStyle tenorSans18white = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 18,
    letterSpacing: 4,
    // height: 18,
    color: Colors.white,
  );
  static TextStyle tenorSans18Black = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 18,
    letterSpacing: 4,
    // height: 18,
    color: Colors.black,
  );
  static TextStyle abhayaLibre38 = TextStyle(
    color: Colors.white,
    fontSize: 38,
    fontFamily: "Abhaya Libre",
    fontWeight: FontWeight(600),
    letterSpacing: 2,
  );

  static TextStyle tenorSans14Black = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 14,
    color: AppColors.pureBlackColor,
  );
  static TextStyle tenorSans14White = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 14,
    color: AppColors.whiteColor,
  );
  static TextStyle tenorSans12DarkGrey = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 12,
    color: AppColors.greyLabelColor,
  );
  static TextStyle tenorSans14GreyLabel = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 14,
    color: AppColors.greyLabelColor,
  );
  static TextStyle tenorSans15Orange = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 15,
    color: AppColors.orangeColor,
  );
  static TextStyle tenorSans16Orange = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 16,
    letterSpacing: 3,
    color: AppColors.orangeColor,
  );
  static TextStyle tenorSans14GreyBody = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 14,
    color: AppColors.greyBodyColor,
  );
  static TextStyle tenorSans14Placeholder = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 14,
    letterSpacing: 1,
    color: AppColors.greyPlaceholderColor,
  );
  static TextStyle tenorSans16GreyLabel = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 16,
    color: AppColors.greyLabelColor,
  );
  static TextStyle tenorSans18Dark = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 18,
    color: AppColors.darkTextColor,
  );
  static TextStyle tenorSans18Body = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 18,
    color: AppColors.greyBodyColor,
    height: 24 / 18,
  );
  static TextStyle tenorSans15GreyLabel = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 15,
    color: AppColors.greyLabelColor,
    height: 24 / 15,
  );
  static TextStyle tenorSans15GreyBody = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 15,
    color: AppColors.greyBodyColor,
    height: 24 / 15,
  );
  static TextStyle tenorSans16Cream = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 16,
    color: AppColors.lightCreamColor,
    letterSpacing: 0.16,
  );
  static TextStyle tenorSans16Black = TextStyle(
    overflow: TextOverflow.ellipsis,
    fontFamily: "Tenor Sans",
    fontWeight: FontWeight(400),
    fontSize: 16,
    color: AppColors.pureBlackColor,
    letterSpacing: 0.16,
  );
}
