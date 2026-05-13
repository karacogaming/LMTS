import 'package:flutter/material.dart';

import 'placeholder_screen.dart';

class ShipsScreen extends StatelessWidget {
  const ShipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      icon: Icons.rocket_launch_outlined,
      title: 'Ships',
      message: 'Fleet inventory and member ship assignments will appear here.',
    );
  }
}
