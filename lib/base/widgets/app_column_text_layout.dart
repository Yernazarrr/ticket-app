import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import 'ticket_text_widget.dart';

class AppColumnTextLayout extends StatelessWidget {
  final String topText;
  final String bottomText;
  final CrossAxisAlignment crossAxisAlignment;

  const AppColumnTextLayout({
    super.key,
    required this.topText,
    required this.bottomText,
    required this.crossAxisAlignment,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: crossAxisAlignment,
      children: [
        TicketTextWidget(
          text: topText,
          textStyle: AppTheme.headLineStyle3.copyWith(color: Colors.white),
        ),
        const SizedBox(height: 5),
        TicketTextWidget(
          text: bottomText,
          textStyle: AppTheme.headLineStyle4.copyWith(color: Colors.white),
        ),
      ],
    );
  }
}
