import 'package:flutter/material.dart';
import '../services/timetable_generator.dart';
import '../models/timetable_config.dart';
import '../models/teacher_model.dart';

class TimetableScreen extends StatelessWidget {
  const TimetableScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final config = TimetableConfig(
      standard: 5,
      sections: ["A", "B"],
      days: ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"],
      periodsPerDay: 5,
      subjects: ["Math", "Science", "English"],
      teachers: [
        TeacherModel("T1", ["Math"]),
        TeacherModel("T2", ["Science"]),
        TeacherModel("T3", ["English"]),
      ],
    );

    final generator = TimetableGenerator(config);
    final timetable = generator.generate();

    return Scaffold(
      appBar: AppBar(title: const Text("Timetable")),
      body: ListView(
        children: timetable.entries.map((sectionEntry) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Section ${sectionEntry.key}",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ...sectionEntry.value.entries.map((dayEntry) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(dayEntry.key),
                    ...dayEntry.value.map((slot) =>
                        Text("${slot.subject} (${slot.teacher})")),
                  ],
                );
              }),
              const Divider(),
            ],
          );
        }).toList(),
      ),
    );
  }
}