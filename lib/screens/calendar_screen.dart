import 'package:flutter/material.dart';

import 'placeholder_screen.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      icon: Icons.calendar_month_outlined,
      title: 'Calendar',
      message:
          'Fleet operations, training windows, and org events will appear here.',
    );
  }
}
