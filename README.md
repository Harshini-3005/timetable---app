# Smart Timetable Generator 📅

A **rule-based scheduling engine** built with **Flutter & Dart** that auto-generates conflict-aware timetables for multi-section schools and colleges — cutting manual scheduling effort significantly.

## ✨ Features

- 🏫 **Dual-Mode Configuration** — Seamlessly switch between *School* mode (Standards & Sections) and *College* mode (Semesters & Departments)
- ⚙️ **Rule-Based Scheduling Engine** — Auto-generates timetables using teacher-subject allocation logic with workload balancing across periods
- 🔁 **Adjacent-Period Repeat Avoidance** — Prevents the same subject from being scheduled in consecutive periods on the same day
- 👩‍🏫 **Dynamic Substitute Management** — Mark teachers absent for a specific day and instantly reassign qualified substitutes, scoped per day without disturbing the rest of the schedule
- 📄 **PDF Export** — Generate and share clean, print-ready timetable PDFs per section
- 🔄 **On-Demand Regeneration** — Reshuffle and regenerate timetables instantly while preserving your configuration
- 📱 **Cross-Platform** — Runs on Android, iOS, Windows, macOS, Linux, and Web

## 🛠️ Tech Stack

- **Framework:** Flutter (Dart)
- **Architecture:** StatefulWidget-based local state management
- **PDF Generation:** `pdf` package
- **File Sharing:** `share_plus`
- **Design System:** Material Design 3 with custom theming

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (>=3.0.0)
- Dart SDK
- Android Studio / VS Code

### Installation

```bash
git clone https://github.com/Harshini-3005/timetable---app.git
cd timetable---app
flutter pub get
flutter run
```

## 📂 Project Structure
lib/
├── models/ # TimetableConfig, TeacherModel, PeriodSlot
├── screens/ # SplashScreen, HomeScreen, TimetableScreen
├── services/ # TimetableGenerator — core scheduling engine
└── main.dart # App entry point

## 🎯 How It Works

1. **Setup** — Configure standard/semester, sections, subjects, and periods per day
2. **Staff Assignment** — Add teachers per section and assign their subjects
3. **Generation** — The engine allocates subjects to periods, balances teacher workload, and avoids adjacent-period repeats
4. **Substitute Handling** — Mark absent teachers for any day; the engine reassigns qualified substitutes for just that day
5. **Export** — Download the finalized timetable as a PDF, ready to print or share

## 🎯 Use Cases

- School administrators automating weekly class schedules
- College departments managing faculty timetables across semesters
- Quick substitute teacher assignment during staff absences

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!

---

**Keywords:** flutter timetable generator, school schedule app, college timetable maker, teacher substitute management, rule-based scheduling, class timetable flutter, dart scheduling engine, education management app, timetable pdf export
