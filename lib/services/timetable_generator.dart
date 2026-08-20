import 'dart:math';
import '../models/teacher_model.dart';
import '../models/timetable_config.dart';
import '../models/period_slot.dart';

class TimetableGenerator {
  final TimetableConfig config;
  final Random random = Random();

  TimetableGenerator(this.config);

  Map<String, Map<String, List<PeriodSlot>>> generate() {
    return generateWithGA();
  }

  // ================= GA =================

  Map<String, Map<String, List<PeriodSlot>>> generateWithGA() {
    List<Map<String, Map<String, List<PeriodSlot>>>> population = [];

    for (int i = 0; i < 40; i++) {
      population.add(generateRandomTimetable());
    }

    for (int gen = 0; gen < 50; gen++) {
      population.sort((a, b) =>
          calculateFitness(b).compareTo(calculateFitness(a)));

      List<Map<String, Map<String, List<PeriodSlot>>>> newPopulation =
          population.take(15).toList();

      while (newPopulation.length < 40) {
        var p1 = newPopulation[random.nextInt(15)];
        var p2 = newPopulation[random.nextInt(15)];

        var child = crossover(p1, p2);
        mutate(child);
        repair(child);

        newPopulation.add(child);
      }

      population = newPopulation;
    }

    population.sort(
        (a, b) => calculateFitness(b).compareTo(calculateFitness(a)));

    return population.first;
  }

  // ================= RANDOM =================

  Map<String, Map<String, List<PeriodSlot>>> generateRandomTimetable() {
    Map<String, Map<String, List<PeriodSlot>>> timetable = {};
    Map<String, Map<String, Set<int>>> teacherSchedule = {};

    for (var t in config.teachers) {
      teacherSchedule[t.name] = {};
      for (var d in config.days) {
        teacherSchedule[t.name]![d] = {};
      }
    }

    for (var section in config.sections) {
      timetable[section] = {};

      for (var day in config.days) {
        timetable[section]![day] = [];

        for (int p = 0; p < config.periodsPerDay; p++) {
          PeriodSlot? slot;

          while (slot == null) {
            String subject =
                config.subjects[random.nextInt(config.subjects.length)];

            var eligible = config.teachers
                .where((t) => t.subjects.contains(subject))
                .toList();

            var teacher = eligible[random.nextInt(eligible.length)];

            if (!teacherSchedule[teacher.name]![day]!.contains(p)) {
              teacherSchedule[teacher.name]![day]!.add(p);
              slot = PeriodSlot(subject, teacher.name);
            }
          }

          timetable[section]![day]!.add(slot);
        }
      }
    }

    return timetable;
  }

  // ================= FITNESS =================

  double calculateFitness(
      Map<String, Map<String, List<PeriodSlot>>> timetable) {
    double penalty = 0;

    for (var section in timetable.keys) {
      Map<String, int> weekly = {};

      for (var day in timetable[section]!.keys) {
        var periods = timetable[section]![day]!;

        Map<String, int> daily = {};
        Map<String, int> teacher = {};

        for (var slot in periods) {
          weekly[slot.subject] = (weekly[slot.subject] ?? 0) + 1;
          daily[slot.subject] = (daily[slot.subject] ?? 0) + 1;
          teacher[slot.teacher] = (teacher[slot.teacher] ?? 0) + 1;
        }

        daily.forEach((s, c) {
          if (c > 2) penalty += (c - 2) * 20;
        });

        teacher.forEach((t, c) {
          if (c > 3) penalty += (c - 3) * 15;
        });

        for (int i = 1; i < periods.length; i++) {
          if (periods[i].subject == periods[i - 1].subject) {
            penalty += 10;
          }
        }
      }

      int total = config.periodsPerDay * config.days.length;
      int expected = total ~/ config.subjects.length;

      weekly.forEach((s, c) {
        penalty += (c - expected).abs() * 10;
      });
    }

    return 1000 - penalty;
  }

  // ================= CROSSOVER =================

  Map<String, Map<String, List<PeriodSlot>>> crossover(
      Map<String, Map<String, List<PeriodSlot>>> p1,
      Map<String, Map<String, List<PeriodSlot>>> p2) {
    Map<String, Map<String, List<PeriodSlot>>> child = {};

    for (var sec in config.sections) {
      child[sec] = {};
      for (var day in config.days) {
        child[sec]![day] =
            random.nextBool() ? List.from(p1[sec]![day]!) : List.from(p2[sec]![day]!);
      }
    }

    return child;
  }

  void mutate(Map<String, Map<String, List<PeriodSlot>>> t) {
    if (random.nextDouble() < 0.3) {
      var sec = config.sections[random.nextInt(config.sections.length)];
      var day = config.days[random.nextInt(config.days.length)];

      var p = t[sec]![day]!;

      int i = random.nextInt(p.length);
      int j = random.nextInt(p.length);

      var temp = p[i];
      p[i] = p[j];
      p[j] = temp;
    }
  }

  void repair(Map<String, Map<String, List<PeriodSlot>>> t) {
    for (var sec in t.keys) {
      for (var day in t[sec]!.keys) {
        var p = t[sec]![day]!;

        for (int i = 2; i < p.length; i++) {
          if (p[i].teacher == p[i - 1].teacher &&
              p[i].teacher == p[i - 2].teacher) {

            var subject = p[i].subject;

            var alt = config.teachers
                .where((t) => t.subjects.contains(subject))
                .toList();

            p[i].teacher =
                alt[random.nextInt(alt.length)].name;
          }
        }
      }
    }
  }
}