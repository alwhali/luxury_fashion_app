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
}
