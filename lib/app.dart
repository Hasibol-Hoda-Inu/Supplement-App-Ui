import 'package:flutter/material.dart';

import 'ui/screens/home_screen.dart';

class MedicineApp extends StatelessWidget {
  const MedicineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),


    );
  }
}
