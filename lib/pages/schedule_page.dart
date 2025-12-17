import 'package:flutter/material.dart';

class SchedulePage extends StatelessWidget {
  const SchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        ListTile(title: Text("Monday - Math (9:00 - 11:00)")),
        ListTile(title: Text("Tuesday - Programming (10:00 - 12:00)")),
        ListTile(title: Text("Wednesday - Physics (8:00 - 10:00)")),
        ListTile(title: Text("Friday - Databases (13:00 - 15:00)")),
      ],
    );
  }
}
