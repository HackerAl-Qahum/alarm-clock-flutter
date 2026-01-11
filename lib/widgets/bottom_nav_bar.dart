import 'package:flutter/material.dart';
import '../screens/alarm/alarm_screen.dart';
import '../screens/stopwatch/stopwatch_screen.dart';
import '../screens/timer/timer_screen.dart';
import '../screens/world_clock/world_clock_screen.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int currentIndex = 0;

  final screens = const [
    AlarmScreen(),
    StopwatchScreen(),
    TimerScreen(),
    WorldClockScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.alarm,color: Colors.white,), label: 'المنبّه'),
          BottomNavigationBarItem(icon: Icon(Icons.timer,color: Colors.white), label: 'ساعة الإيقاف'),
          BottomNavigationBarItem(icon: Icon(Icons.hourglass_bottom,color: Colors.white), label: 'المؤقّت'),
          BottomNavigationBarItem(icon: Icon(Icons.public,color: Colors.white), label: 'العالمية'),
        ],
      ),
    );
  }
}
