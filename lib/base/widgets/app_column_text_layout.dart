import 'package:flutter/material.dart';

import 'ticket_text_widget.dart';

class AppColumnTextLayout extends StatelessWidget {
  final String topText;
  final String bottomText;
  final CrossAxisAlignment crossAxisAlignment;
  final bool? isColor;

  const AppColumnTextLayout({
    super.key,
    required this.topText,
    required this.bottomText,
    required this.crossAxisAlignment,
    this.isColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: crossAxisAlignment,
      children: [
        TicketTextWidget(
          text: topText,
          isColor: isColor,
        ),
        const SizedBox(height: 5),
        TicketTextWidget(
          text: bottomText,
          isColor: isColor,
        ),
      ],
    );
  }
}
