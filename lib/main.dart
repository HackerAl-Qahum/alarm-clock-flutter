import 'package:flutter/material.dart';

import ' core/theme/app_theme.dart';
import 'widgets/bottom_nav_bar.dart';

void main() {
  runApp(amarColok ());
}

class amarColok extends StatelessWidget {
  const amarColok({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: BottomNavBar(),
    );
  }
}
