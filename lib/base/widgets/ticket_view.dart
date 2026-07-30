import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import 'app_column_text_layout.dart';
import 'app_layout_builder_widget.dart';
import 'big_circle.dart';
import 'big_dot.dart';
import 'ticket_text_widget.dart';

class TicketView extends StatelessWidget {
  final Map<String, dynamic> ticket;
  final bool isWholeScreen;
  final bool? isColor;
  const TicketView({
    super.key,
    required this.ticket,
    this.isWholeScreen = false,
    this.isColor,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    final from = ticket['from'] as Map<String, dynamic>;
    final to = ticket['to'] as Map<String, dynamic>;

    return SizedBox(
      width: size.width * 0.85,
      height: 190,
      child: Container(
        margin: .only(right: isWholeScreen == true ? 0 : 16),
        child: Column(
          mainAxisSize: .min,
          children: [
            Container(
              padding: const .all(16),
              decoration: BoxDecoration(
                color: isColor == null
                    ? AppColors.ticketBlueColor
                    : AppColors.ticketWhiteColor,
                borderRadius: const .only(
                  topLeft: .circular(21),
                  topRight: .circular(21),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      TicketTextWidget(
                        text: from['code'] as String,
                        isColor: isColor,
                      ),
                      Expanded(child: Container()),
                      BigDot(isColor: isColor),
                      Expanded(
                        child: Stack(
                          children: [
                            const SizedBox(
                              height: 24,
                              child: AppLayoutBuilderWidget(
                                randomDivider: 6,
                              ),
                            ),
                            Center(
                              child: Icon(
                                FluentIcons.airplane_16_filled,
                                color: isColor == null
                                    ? AppColors.planeColor
                                    : AppColors.planeSecondColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      BigDot(isColor: isColor),
                      Expanded(child: Container()),
                      TicketTextWidget(
                        text: to['code'] as String,
                        isColor: isColor,
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      SizedBox(
                        width: 100,
                        child: TicketTextWidget(
                          text: from['name'] as String,
                          isColor: isColor,
                        ),
                      ),
                      Expanded(child: Container()),
                      TicketTextWidget(
                        text: ticket['flying_time'] as String,
                        isColor: isColor,
                      ),
                      Expanded(child: Container()),
                      SizedBox(
                        width: 100,
                        child: TicketTextWidget(
                          text: to['name'] as String,
                          textAlign: .end,
                          isColor: isColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: isColor == null
                    ? AppColors.ticketOrangeColor
                    : AppColors.ticketWhiteColor,
              ),
              child: Row(
                children: [
                  BigCircle(
                    isRight: false,
                    isColor: isColor,
                  ),
                  Expanded(
                    child: AppLayoutBuilderWidget(
                      randomDivider: 20,
                      width: 6,
                      isColor: isColor,
                    ),
                  ),
                  BigCircle(
                    isRight: true,
                    isColor: isColor,
                  ),
                ],
              ),
            ),
            Container(
              padding: const .all(16),
              decoration: BoxDecoration(
                color: isColor == null
                    ? AppColors.ticketOrangeColor
                    : AppColors.ticketWhiteColor,
                borderRadius: .only(
                  bottomLeft: .circular(isColor == null ? 21 : 0),
                  bottomRight: .circular(isColor == null ? 21 : 0),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      AppColumnTextLayout(
                        topText: ticket['date'] as String,
                        bottomText: 'Date',
                        crossAxisAlignment: .start,
                        isColor: isColor,
                      ),
                      AppColumnTextLayout(
                        topText: ticket['departure_time'] as String,
                        bottomText: 'Departure time',
                        crossAxisAlignment: .center,
                        isColor: isColor,
                      ),
                      AppColumnTextLayout(
                        topText: ticket['number'].toString(),
                        bottomText: 'Number',
                        crossAxisAlignment: .end,
                        isColor: isColor,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
