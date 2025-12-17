import 'package:flutter/material.dart';

class GradesPage extends StatelessWidget {
  const GradesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final grades = {
      "Math": "A",
      "Physics": "B+",
      "Programming": "A+",
      "Databases": "A",
    };

    return ListView(
      children: grades.entries.map((e) {
        return ListTile(
          title: Text(e.key),
          trailing: Text(
            e.value,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        );
      }).toList(),
    );
  }
}
