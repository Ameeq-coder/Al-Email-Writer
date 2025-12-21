import 'package:ai_email_writer/AiEmailWriterScreen.dart';
import 'package:ai_email_writer/MyEmails.dart';
import 'package:ai_email_writer/PromptsScreen.dart';
import 'package:flutter/material.dart';

import 'Account.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // Replace with your image asset paths
  final List<String> iconPaths = [
    'assets/images/Home.png',
    'assets/images/Prompts.png',
    'assets/images/Emails.png',
    'assets/images/Profile.png',
  ];

  final List<String> labels = [
    "Home",
    "Prompts",
    "My Emails",
    "Account",
  ];

  // List of screens corresponding to each tab
  final List<Widget> _screens = [
    const AiEmailWriterScreen(),
    const PromptsScreen(),
    const MyEmails(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F9),

      /// Display the current screen based on _currentIndex
      body: _screens[_currentIndex],

      /// Bottom Navigation
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 10,
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(4, (index) {
              final bool isSelected = _currentIndex == index;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ImageIcon(
                      AssetImage(iconPaths[index]),
                      color: isSelected ? Colors.blue : Colors.grey,
                      size: 24,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      labels[index],
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isSelected ? Colors.blue : Colors.grey,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
