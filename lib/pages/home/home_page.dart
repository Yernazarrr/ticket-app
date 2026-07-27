import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

import '../../base/widgets/app_double_text.dart';
import '../../base/widgets/ticket_view.dart';
import '../../core/router/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_images.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/all_json.dart';
import 'widgets/hotel.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      body: ListView(
        children: [
          const SizedBox(height: 40),
          Container(
            padding: const .symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          'Good morning',
                          style: AppTheme.headLineStyle3,
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Book Tickets',
                          style: AppTheme.headLineStyle1,
                        ),
                      ],
                    ),
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: .circular(10),
                        image: const DecorationImage(
                          image: AssetImage(AppImages.logo),
                          fit: .fill,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                Container(
                  padding: const .symmetric(horizontal: 12, vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF4F6FD),
                    borderRadius: .circular(10),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        FluentIcons.search_16_regular,
                        color: Color(0xFFBFC205),
                      ),
                      Text('Search'),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                AppDoubleText(
                  bigText: 'Upcoming Flights',
                  smallText: 'View all',
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.allTickets,
                  ),
                ),
                const SizedBox(height: 20),
                SingleChildScrollView(
                  scrollDirection: .horizontal,
                  child: Row(
                    children: ticketList
                        .take(ticketList.length)
                        .map(
                          (ticket) => TicketView(ticket: ticket),
                        )
                        .toList(),
                  ),
                ),
                const SizedBox(height: 40),
                AppDoubleText(
                  bigText: 'Hotels',
                  smallText: 'View all',
                  onTap: () {},
                ),
                const SizedBox(height: 20),
                SingleChildScrollView(
                  scrollDirection: .horizontal,
                  child: Row(
                    children: hotelList
                        .take(hotelList.length)
                        .map(
                          (hotel) => Hotel(hotel: hotel),
                        )
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
