import 'package:flutter/material.dart';
import 'package:flutter_frontend/widgets/window_button.dart';
import 'package:window_manager/window_manager.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanStart: (_) => windowManager.startDragging(),
      child: Container(
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        color: const Color(0xFF1E1E1E),
        child: Row(
          children: [
            // App icon
            const Icon(Icons.api, color: Colors.white),
            const SizedBox(width: 8),

            // Title
            const Text(
              "My Desktop App",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(width: 20),

            // Search bar
            Expanded(
              child: Container(
                height: 32,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const TextField(
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Search...",
                    hintStyle: TextStyle(color: Colors.white38),
                    border: InputBorder.none,
                    isDense: true,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 10),

            // Notification
            IconButton(
              icon: const Icon(Icons.notifications_none, color: Colors.white),
              onPressed: () {},
            ),

            // Settings
            IconButton(
              icon: const Icon(Icons.settings, color: Colors.white),
              onPressed: () {},
            ),

            // Profile
            const CircleAvatar(
              radius: 14,
              child: Icon(Icons.person, size: 18),
            ),

            const SizedBox(width: 10),

            // Window buttons
            const WindowButtons(),
          ],
        ),
      ),
    );
  }
}