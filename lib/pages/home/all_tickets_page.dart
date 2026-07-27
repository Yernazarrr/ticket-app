import 'package:flutter/material.dart';

import '../../base/widgets/ticket_view.dart';
import '../../core/utils/all_json.dart';

class AllTicketsPage extends StatelessWidget {
  const AllTicketsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text('All tickets'),
      ),
      body: ListView(
        children: [
          SingleChildScrollView(
            child: Column(
              children: ticketList
                  .map(
                    (ticket) => Container(
                      margin: const .only(bottom: 20),
                      child: TicketView(
                        ticket: ticket,
                        isWholeScreen: true,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
