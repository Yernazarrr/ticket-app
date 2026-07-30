import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class BigCircle extends StatelessWidget {
  final bool isRight;
  final bool? isColor;

  const BigCircle({super.key, required this.isRight, this.isColor});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 20,
      width: 10,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: isColor == null
              ? AppColors.dotWhiteColor
              : Colors.grey.shade200,
          borderRadius: isRight == true
              ? const .only(
                  topLeft: .circular(10),
                  bottomLeft: .circular(10),
                )
              : const .only(
                  topRight: .circular(10),
                  bottomRight: .circular(10),
                ),
        ),
      ),
    );
  }
}
