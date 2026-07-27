import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';

class AppTextIcon extends StatelessWidget {
  final IconData icon;
  final String text;
  const AppTextIcon({
    super.key,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .symmetric(vertical: 12, horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: .circular(10),
        color: Colors.white,
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.planeColor,
          ),
          const SizedBox(width: 10),
          Text(
            text,
            style: AppTheme.textStyle,
          ),
        ],
      ),
    );
  }
}
