import 'package:flutter/material.dart';

import 'placeholder_screen.dart';

class MembersScreen extends StatelessWidget {
  const MembersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      icon: Icons.groups_2_outlined,
      title: 'Members',
      message: 'Roster search, roles, and member profiles will appear here.',
    );
  }
}
