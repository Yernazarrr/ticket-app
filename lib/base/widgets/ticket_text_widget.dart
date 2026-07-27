import 'package:flutter/material.dart';

class TicketTextWidget extends StatelessWidget {
  final String text;
  final TextStyle textStyle;
  final TextAlign? textAlign;

  const TicketTextWidget({
    super.key,
    required this.text,
    required this.textStyle,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: textStyle,
      textAlign: textAlign,
    );
  }
}
