import 'package:flutter/material.dart';
import 'package:pedometer/pedometer.dart';

class StepsScreen extends StatefulWidget {
  const StepsScreen({super.key});

  @override
  State<StepsScreen> createState() => _StepsScreenState();
}

class _StepsScreenState extends State<StepsScreen> {
  late Stream<StepCount> _stepCountStream;
  int steps = 0;

  @override
  void initState() {
    super.initState();
    _stepCountStream = Pedometer.stepCountStream;
    _stepCountStream.listen(onStepCount).onError(onError);
  }

  void onStepCount(StepCount event) {
    setState(() {
      steps = event.steps;
    });
  }

  void onError(error) {
    print('Step Count Error: $error');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Foot Steps')),
      body: Center(
        child: Text(
          'Steps Taken: $steps',
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}