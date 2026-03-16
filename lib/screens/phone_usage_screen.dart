import 'package:flutter/material.dart';
import 'dart:async';

class PhoneUsageScreen extends StatefulWidget {
  const PhoneUsageScreen({super.key});

  @override
  State<PhoneUsageScreen> createState() => _PhoneUsageScreenState();
}

class _PhoneUsageScreenState extends State<PhoneUsageScreen> {
  Timer? _timer;
  int _secondsUsed = 0;
  bool _tracking = false;

  @override
  void initState() {
    super.initState();
    _startTracking();
  }

  void _startTracking() {
    if (_tracking) return;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _secondsUsed++;
      });
    });
    _tracking = true;
  }

  void _stopTracking() {
    _timer?.cancel();
    _tracking = false;
  }

  String _formatTime(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final secs = seconds % 60;
    return '${hours.toString().padLeft(2,'0')}:${minutes.toString().padLeft(2,'0')}:${secs.toString().padLeft(2,'0')}';
  }

  @override
  void dispose() {
    _stopTracking();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Phone Usage Tracker")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.phone_android, size: 80, color: Colors.green),
            const SizedBox(height: 30),
            Text(
              _formatTime(_secondsUsed),
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _tracking ? _stopTracking : _startTracking,
              child: Text(_tracking ? "Pause Tracking" : "Resume Tracking"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                _stopTracking();
                setState(() {
                  _secondsUsed = 0;
                });
              },
              child: const Text("Reset"),
            ),
          ],
        ),
      ),
    );
  }
}