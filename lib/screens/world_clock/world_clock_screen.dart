import 'package:flutter/material.dart';

class WorldClockScreen extends StatelessWidget {
  const WorldClockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'الساعة العالمية',
          style: TextStyle(fontSize: 30),
        ),
      ),
    );
  }
}
