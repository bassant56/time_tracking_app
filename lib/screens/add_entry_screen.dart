import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/time_entry.dart';
import '../providers/project_provider.dart';
import '../providers/task_provider.dart';
import '../providers/time_entry_provider.dart';
import 'package:intl/intl.dart';

class AddEntryScreen extends StatefulWidget {
  const AddEntryScreen({super.key});

  @override
  State<AddEntryScreen> createState() => _AddEntryScreenState();
}

class _AddEntryScreenState extends State<AddEntryScreen> {
  String? selectedProject;
  String? selectedTask;
  final TextEditingController notesController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final projects = Provider.of<ProjectProvider>(context).projects;
    final tasks = selectedProject != null
        ? Provider.of<TaskProvider>(context).tasksByProject(selectedProject!)
        : <dynamic>[];

    return Scaffold(
      appBar: AppBar(title: const Text("Add Time Entry")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Project Dropdown
            DropdownButton<String>(
              isExpanded: true,
              value: selectedProject,
              hint: const Text('Select Project'),
              onChanged: (value) {
                setState(() {
                  selectedProject = value!;
                  selectedTask = null; // reset task when project changes
                });
              },
              items: projects.map<DropdownMenuItem<String>>((p) {
                return DropdownMenuItem<String>(
                  value: p.name,
                  child: Text(p.name),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            // Task Dropdown
            DropdownButton<String>(
              isExpanded: true,
              value: selectedTask,
              hint: const Text('Select Task'),
              onChanged: (value) {
                setState(() {
                  selectedTask = value!;
                });
              },
              items: tasks.map<DropdownMenuItem<String>>((t) {
                return DropdownMenuItem<String>(
                  value: t.name,
                  child: Text(t.name),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            // Total Time
            TextField(
              controller: timeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Total Time (hours)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Notes
            TextField(
              controller: notesController,
              decoration: const InputDecoration(
                labelText: "Notes",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Date Picker
            Row(
              children: [
                Expanded(
                  child: Text("Date: ${DateFormat.yMd().format(selectedDate)}"),
                ),
                TextButton(
                  onPressed: () async {
                    DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: selectedDate,
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      setState(() {
                        selectedDate = picked;
                      });
                    }
                  },
                  child: const Text("Select Date"),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Add Entry Button
            ElevatedButton(
              onPressed: () {
                if (selectedProject != null &&
                    selectedTask != null &&
                    timeController.text.isNotEmpty) {
                  final entry = TimeEntry(
                    project: selectedProject!,
                    task: selectedTask!,
                    totalTime: double.parse(timeController.text),
                    date: selectedDate,
                    notes: notesController.text,
                  );

                  Provider.of<TimeEntryProvider>(context, listen: false)
                      .addEntry(entry);

                  Navigator.pop(context);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please fill all required fields"),
                    ),
                  );
                }
              },
              child: const Text("Add Entry"),
            ),
          ],
        ),
      ),
    );
  }
}
