import 'package:flutter/material.dart';

import 'placeholder_screen.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      icon: Icons.admin_panel_settings_outlined,
      title: 'Admin',
      message:
          'Member approvals, role management, and command settings will appear here.',
    );
  }
}
