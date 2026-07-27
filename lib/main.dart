import 'package:flutter/material.dart';

import 'base/bottom_nav_bar.dart';
import 'core/router/app_routes.dart';
import 'pages/home/all_tickets_page.dart';

void main(List<String> args) {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        AppRoutes.home: (context) => const BottomNavBar(),
        AppRoutes.allTickets: (context) => const AllTicketsPage(),
      },
    );
  }
}
