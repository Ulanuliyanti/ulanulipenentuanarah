import 'package:flutter/material.dart';

class SensorCard extends StatelessWidget {
  final String title;
  final List<Map<String, dynamic>> values;

  const SensorCard({
    Key? key,
    required this.title,
    required this.values,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                )),
            const SizedBox(height: 8),
            ...values.map((item) => Text("${item['label']}: ${item['value']}")),
          ],
        ),
      ),
    );
  }
}
