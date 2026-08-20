import 'package:flutter/material.dart';
import 'timetable_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Timetable Generator")),
      body: Center(
        child: ElevatedButton(
          child: const Text("Generate Timetable"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const TimetableScreen(),
              ),
            );
          },
        ),
      ),
    );
  }
}