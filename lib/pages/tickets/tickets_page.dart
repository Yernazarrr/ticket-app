import 'package:flutter/material.dart';

import '../../base/widgets/ticket_view.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/all_json.dart';
import '../search/widgets/app_ticket_tabs.dart';

class TicketsPage extends StatelessWidget {
  const TicketsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackgroundColor,
      body: ListView(
        padding: const .symmetric(horizontal: 20, vertical: 20),
        children: [
          const SizedBox(height: 40),
          Text(
            'Tickets',
            style: AppTheme.headLineStyle1,
          ),
          const SizedBox(height: 20),
          const AppTicketTabs(
            firstTabText: 'Upcoming',
            secondTabText: 'Previous',
          ),
          const SizedBox(height: 20),
          Container(
            padding: const .only(left: 16),
            child: TicketView(
              ticket: ticketList.first,
              isColor: true,
            ),
          ),
        ],
      ),
    );
  }
}
