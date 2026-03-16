import 'package:flutter/material.dart';
import 'screens/steps_screen.dart';
import 'screens/sleep_screen.dart';
import 'screens/exercise_screen.dart';
import 'screens/body_fitness_screen.dart';
import 'screens/phone_usage_screen.dart';

void main() {
  runApp(const DailyRoutineApp());
}

class DailyRoutineApp extends StatelessWidget {
  const DailyRoutineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Daily Routine Manager',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, dynamic>> features = const [
    {"title": "Foot Steps", "icon": Icons.directions_walk},
    {"title": "Exercise Time", "icon": Icons.fitness_center},
    {"title": "Sleep / Wakeup", "icon": Icons.bed},
    {"title": "Body Fitness", "icon": Icons.monitor_heart},
    {"title": "Phone Usage", "icon": Icons.phone_android},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daily Routine Manager"),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),
        itemCount: features.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              switch (features[index]["title"]) {
                case "Foot Steps":
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const StepsScreen()),
                  );
                  break;
                case "Exercise Time":
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ExerciseScreen()),
                  );
                  break;
                case "Sleep / Wakeup":
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const SleepScreen()),
                  );
                  break;
                case "Body Fitness":
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const BodyFitnessScreen()),
                  );
                  break;
                case "Phone Usage":
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const PhoneUsageScreen()),
                  );
                  break;
                default:
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          '${features[index]["title"]} screen not implemented yet!'),
                    ),
                  );
              }
            },
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    features[index]["icon"],
                    size: 50,
                    color: Colors.green,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    features[index]["title"],
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}