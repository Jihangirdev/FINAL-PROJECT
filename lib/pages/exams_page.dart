import 'package:flutter/material.dart';

class ExamsPage extends StatefulWidget {
  const ExamsPage({super.key});

  @override
  State<ExamsPage> createState() => _ExamsPageState();
}

class _ExamsPageState extends State<ExamsPage> {
  final TextEditingController controller = TextEditingController();
  final List<String> exams = [];

  void addExam() {
    if (controller.text.isEmpty) return;
    setState(() {
      exams.add(controller.text);
      controller.clear();
    });
  }

  void removeExam(int index) {
    setState(() {
      exams.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    labelText: "Add Exam",
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: addExam,
              )
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: exams.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(exams[index]),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => removeExam(index),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
