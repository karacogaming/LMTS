import 'package:flutter/material.dart';

import 'placeholder_screen.dart';

class MessageBoardScreen extends StatelessWidget {
  const MessageBoardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      icon: Icons.forum_outlined,
      title: 'Message Board',
      message:
          'Organization announcements and member threads will appear here.',
    );
  }
}
