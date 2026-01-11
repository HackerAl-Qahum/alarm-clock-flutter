import 'package:flutter/material.dart';

class StopwatchScreen extends StatelessWidget {
  const StopwatchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          '00 : 00 : 00',
          style: TextStyle(fontSize: 40),
        ),
      ),
    );
  }
}
