import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';

class TicketPromotion extends StatelessWidget {
  const TicketPromotion({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Container(
          padding: const .symmetric(horizontal: 15, vertical: 15),
          width: size.width * .42,
          height: 435,
          decoration: BoxDecoration(
            borderRadius: .circular(20),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.green.shade200,
                blurRadius: 1,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                height: 190,
                decoration: BoxDecoration(
                  borderRadius: .circular(12),
                  image: const DecorationImage(
                    image: AssetImage('assets/images/logo.png'),
                    fit: .cover,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '20% discount on the early booking of this flight. Don\'t miss',
                style: AppTheme.headLineStyle2,
              ),
            ],
          ),
        ),
        Column(
          children: [
            Stack(
              children: [
                Container(
                  padding: const .symmetric(
                    vertical: 15,
                    horizontal: 15,
                  ),
                  width: size.width * .44,
                  height: 210,
                  decoration: BoxDecoration(
                    borderRadius: .circular(18),
                    color: AppColors.discountBackgroundColor,
                  ),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        'Discount\nfor survey',
                        style: AppTheme.headLineStyle2.copyWith(
                          fontWeight: .bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Take the survey about our services and get discount',
                        style: AppTheme.headLineStyle2.copyWith(
                          fontWeight: .w500,
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: -45,
                  top: -40,
                  child: Container(
                    padding: const .all(30),
                    decoration: BoxDecoration(
                      shape: .circle,
                      border: .all(
                        width: 18,
                        color: AppColors.circleColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Container(
              padding: const .symmetric(horizontal: 15, vertical: 15),
              width: size.width * .44,
              height: 210,
              decoration: BoxDecoration(
                color: const Color(0xFFEC6545),
                borderRadius: .circular(18),
              ),
              child: Column(
                children: [
                  Text(
                    'Take love',
                    style: AppTheme.headLineStyle2.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    '😍🥰😻',
                    style: AppTheme.headLineStyle2.copyWith(
                      color: Colors.white,
                      fontSize: 48,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
