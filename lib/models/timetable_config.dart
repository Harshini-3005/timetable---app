import 'teacher_model.dart';

class TimetableConfig {
  int standard;
  List<String> sections;
  List<String> days;
  int periodsPerDay;
  List<String> subjects;
  List<TeacherModel> teachers;

  TimetableConfig({
    required this.standard,
    required this.sections,
    required this.days,
    required this.periodsPerDay,
    required this.subjects,
    required this.teachers,
  });
}