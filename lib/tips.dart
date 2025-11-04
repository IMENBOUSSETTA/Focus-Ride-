import 'package:flutter/material.dart';

class Tips extends StatefulWidget {
  const Tips({super.key});

  @override
  State<Tips> createState() => _TipsState();
}

class _TipsState extends State<Tips> {
  final List<Map<String, dynamic>> drowsinessSigns = [
    {"icon": Icons.remove_red_eye, "text": "Blank stare"},
    {"icon": Icons.psychology, "text": "Difficulty concentrating"},
    {"icon": Icons.airline_seat_recline_extra, "text": "Slow blinks"},
    {"icon": Icons.speed, "text": "Yawning frequently"},
    {"icon": Icons.access_alarm, "text": "Feeling heavy eyelids"},
    {"icon": Icons.directions_walk, "text": "Restlessness or inability to stay still"},
    {"icon": Icons.warning, "text": "Nodding off unintentionally"},
    {"icon": Icons.schedule, "text": "Driving at inconsistent speeds"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image of drowsiness while driving
            const Text(
              "Signs of Drowsiness",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                color: Colors.purple,
              ),
            ),
            const SizedBox(height: 20),
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                "assets/images/drowsiness.jpg", // Add this image in assets/images
                width: double.infinity,
                height: 180,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),

            // List of drowsiness signs
            Expanded(
              child: ListView.separated(
                itemCount: drowsinessSigns.length,
                separatorBuilder: (context, index) => const Divider(),
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Icon(drowsinessSigns[index]["icon"], color: Colors.lightBlueAccent),
                    title: Text(
                      drowsinessSigns[index]["text"],
                      style: const TextStyle(fontSize: 16),
                    ),
                  );
                },
              ),
            ),

            // Prevention message
            const SizedBox(height: 10),
            const Center(
              child: Text(
                "If you experience these signs, take a break immediately!",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
