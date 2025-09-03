
import 'package:flutter/material.dart';

class ExerciseScreen extends StatefulWidget {
  const ExerciseScreen({super.key});

  @override
  State<ExerciseScreen> createState() => _ExerciseScreenState();
}

class _ExerciseScreenState extends State<ExerciseScreen> {
  int _secondsRemaining = 45;
  // This would typically be managed by a timer or state management
  // For simplicity, we'll just use a static value for the mockup
  final int _totalExercises = 10;
  final int _completedExercises = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: const Text(
          'Focus Shifting Exercise',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Eye exercise illustration (placeholder)
            Image.asset(
              'assets/eye_exercise_illustration.png', // You'll need to add this asset
              height: 100,
            ),
            const SizedBox(height: 40),
            // Timer Circle
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 200,
                  height: 200,
                  child: CircularProgressIndicator(
                    value: _secondsRemaining / 60, // Assuming a 60-second max for progress
                    strokeWidth: 10,
                    backgroundColor: Colors.blue.shade100,
                    valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF007BFF)),
                  ),
                ),
                Text(
                  '00:${_secondsRemaining.toString().padLeft(2, '0')}',
                  style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 60),
            // Control Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildControlButton('Pause', Icons.pause, () {
                  // TODO: Implement pause functionality
                }),
                _buildControlButton('Reset', Icons.refresh, () {
                  // TODO: Implement reset functionality
                }),
                _buildControlButton('Complete', Icons.check, () {
                  // TODO: Implement complete functionality
                }, isPrimary: true),
              ],
            ),
            const SizedBox(height: 60),
            // Progress Bar
            LinearProgressIndicator(
              value: _completedExercises / _totalExercises,
              backgroundColor: Colors.grey.shade300,
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF007BFF)),
              minHeight: 8,
              borderRadius: BorderRadius.circular(5),
            ),
            const SizedBox(height: 10),
            Text(
              '$_completedExercises/$_totalExercises exercises completed today',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildControlButton(String text, IconData icon, VoidCallback onPressed, {bool isPrimary = false}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: ElevatedButton.icon(
          onPressed: onPressed,
          icon: Icon(icon, color: isPrimary ? Colors.white : Colors.black87),
          label: Text(
            text,
            style: TextStyle(color: isPrimary ? Colors.white : Colors.black87),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: isPrimary ? const Color(0xFF007BFF) : Colors.grey.shade200,
            padding: const EdgeInsets.symmetric(vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            elevation: 0,
          ),
        ),
      ),
    );
  }
}


