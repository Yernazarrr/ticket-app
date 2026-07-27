import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';

class Hotel extends StatelessWidget {
  final Map<String, dynamic> hotel;
  const Hotel({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Container(
      width: size.width * 0.6,
      height: 350,
      padding: const .all(8.0),
      margin: const .only(right: 16),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: .circular(18),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: .circular(12),
              image: const DecorationImage(
                fit: .cover,
                image: AssetImage('assets/images/logo.png'),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const .only(left: 15),
            child: Text(
              hotel['place'] as String,
              style: AppTheme.headLineStyle1.copyWith(
                color: AppColors.kakiColor,
              ),
            ),
          ),
          const SizedBox(height: 5),
          Padding(
            padding: const .only(left: 15),
            child: Text(
              hotel['destination'] as String,
              style: AppTheme.headLineStyle3.copyWith(
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 5),
          Padding(
            padding: const .only(left: 15),
            child: Text(
              '\$${hotel['price'].toString()}/night',
              style: AppTheme.headLineStyle1.copyWith(
                color: AppColors.kakiColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
