import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class TicketTextWidget extends StatelessWidget {
  final String text;
  final TextAlign? textAlign;
  final bool? isColor;

  const TicketTextWidget({
    super.key,
    required this.text,
    this.textAlign,
    this.isColor,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: isColor == null
          ? AppTheme.headLineStyle4.copyWith(color: Colors.white)
          : AppTheme.headLineStyle4,
      textAlign: textAlign,
    );
  }
}
