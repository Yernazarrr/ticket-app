import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';

class FindTickets extends StatelessWidget {
  const FindTickets({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .symmetric(vertical: 18, horizontal: 18),
      decoration: BoxDecoration(
        borderRadius: .circular(10),
        color: AppColors.findTicketsColor,
      ),
      child: Center(
        child: Text(
          'Find tickets',
          style: AppTheme.textStyle.copyWith(
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
