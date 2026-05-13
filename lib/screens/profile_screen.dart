import 'package:flutter/material.dart';

import 'placeholder_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      icon: Icons.badge_outlined,
      title: 'Profile',
      message:
          'Your display name, Star Citizen handle, Discord, and bio will appear here.',
    );
  }
}
