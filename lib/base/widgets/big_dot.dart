import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class BigDot extends StatelessWidget {
  final bool? isColor;
  const BigDot({super.key, this.isColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .all(3),
      decoration: BoxDecoration(
        border: .all(
          width: 2.5,
          color: isColor == null
              ? AppColors.dotWhiteColor
              : AppColors.dotBlueColor,
        ),
        borderRadius: .circular(20),
      ),
    );
  }
}
