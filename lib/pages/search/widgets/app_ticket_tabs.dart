import 'package:flutter/material.dart';

class AppTicketTabs extends StatelessWidget {
  final String firstTabText;
  final String secondTabText;
  const AppTicketTabs({
    super.key,
    required this.firstTabText,
    required this.secondTabText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: .circular(50),
        color: const Color(0xFFF4F6FD),
      ),
      child: Row(
        children: [
          AppTabs(
            tabText: firstTabText,
          ),
          AppTabs(
            tabText: secondTabText,
            isTabSelected: true,
          ),
        ],
      ),
    );
  }
}

class AppTabs extends StatelessWidget {
  final String tabText;
  final bool isTabSelected;
  const AppTabs({
    super.key,
    this.tabText = '',
    this.isTabSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Container(
      padding: const .symmetric(vertical: 7),
      width: size.width * .44,
      decoration: BoxDecoration(
        color: isTabSelected == false ? Colors.white : Colors.transparent,
        borderRadius: isTabSelected == false
            ? .horizontal(left: const .circular(50))
            : .horizontal(right: const .circular(50)),
      ),
      child: Center(child: Text(tabText)),
    );
  }
}
