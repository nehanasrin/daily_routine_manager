import 'package:flutter/material.dart';

class SleepScreen extends StatefulWidget {
  const SleepScreen({super.key});

  @override
  State<SleepScreen> createState() => _SleepScreenState();
}

class _SleepScreenState extends State<SleepScreen> {
  TimeOfDay? _sleepTime;
  TimeOfDay? _wakeTime;
  String _sleepDuration = '';

  Future<void> _pickSleepTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _sleepTime ?? TimeOfDay(hour: 22, minute: 0),
    );
    if (picked != null) {
      setState(() {
        _sleepTime = picked;
        _calculateSleepDuration();
      });
    }
  }

  Future<void> _pickWakeTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _wakeTime ?? TimeOfDay(hour: 6, minute: 0),
    );
    if (picked != null) {
      setState(() {
        _wakeTime = picked;
        _calculateSleepDuration();
      });
    }
  }

  void _calculateSleepDuration() {
    if (_sleepTime == null || _wakeTime == null) return;

    final sleepMinutes = _sleepTime!.hour * 60 + _sleepTime!.minute;
    final wakeMinutes = _wakeTime!.hour * 60 + _wakeTime!.minute;

    int durationMinutes = wakeMinutes - sleepMinutes;
    if (durationMinutes <= 0) durationMinutes += 24 * 60; // crosses midnight

    final hours = durationMinutes ~/ 60;
    final minutes = durationMinutes % 60;

    _sleepDuration = '${hours}h ${minutes}m';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sleep / Wakeup Calculator")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _pickSleepTime,
              child: Text(
                _sleepTime == null
                    ? 'Select Sleep Time'
                    : 'Sleep Time: ${_sleepTime!.format(context)}',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _pickWakeTime,
              child: Text(
                _wakeTime == null
                    ? 'Select Wakeup Time'
                    : 'Wakeup Time: ${_wakeTime!.format(context)}',
              ),
            ),
            const SizedBox(height: 40),
            if (_sleepDuration.isNotEmpty)
              Text(
                'Total Sleep Duration: $_sleepDuration',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }
}