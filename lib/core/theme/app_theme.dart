import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  AppTheme._();

  static TextStyle textStyle = const TextStyle(
    fontSize: 16,
    fontWeight: .w500,
    color: AppColors.textColor,
  );

  static TextStyle headLineStyle1 = const TextStyle(
    fontSize: 26,
    fontWeight: .bold,
    color: AppColors.textColor,
  );

  static TextStyle headLineStyle2 = const TextStyle(
    fontSize: 21,
    fontWeight: .bold,
    color: AppColors.textColor,
  );

  static TextStyle headLineStyle3 = const TextStyle(
    fontSize: 17,
    fontWeight: .w500,
  );

  static TextStyle headLineStyle4 = TextStyle(
    fontSize: 14,
    fontWeight: .w500,
    color: Colors.grey.shade500,
  );
}
