import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';

class AppDoubleText extends StatelessWidget {
  final String bigText;
  final String smallText;
  final VoidCallback onTap;

  const AppDoubleText({
    super.key,
    required this.bigText,
    required this.smallText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(
          bigText,
          style: AppTheme.headLineStyle2,
        ),

        InkWell(
          onTap: onTap,
          child: Text(
            smallText,
            style: AppTheme.textStyle.copyWith(
              color: AppColors.primaryColor,
            ),
          ),
        ),
      ],
    );
  }
}
