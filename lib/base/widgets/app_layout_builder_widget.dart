import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class AppLayoutBuilderWidget extends StatelessWidget {
  final int randomDivider;
  final double width;
  final bool? isColor;

  const AppLayoutBuilderWidget({
    super.key,
    required this.randomDivider,
    this.width = 3,
    this.isColor,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Flex(
          mainAxisAlignment: .spaceBetween,
          direction: .horizontal,
          children: List.generate(
            (constraints.constrainWidth() / randomDivider).floor(),
            (generator) => SizedBox(
              width: width,
              height: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: isColor == null
                      ? AppColors.dotWhiteColor
                      : Colors.grey.shade300,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
