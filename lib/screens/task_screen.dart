import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../providers/project_provider.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);
    final projectProvider = Provider.of<ProjectProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Tasks")),
      body: taskProvider.tasks.isEmpty
          ? const Center(
              child: Text("No tasks yet", style: TextStyle(color: Colors.grey)))
          : ListView(
              children: taskProvider.tasks
                  .map((t) => ListTile(
                        title: Text(t.name),
                        subtitle: Text("Project: ${t.project}"),
                      ))
                  .toList(),
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          String? selectedProject;
          final taskController = TextEditingController();

          showDialog(
            context: context,
            builder: (_) => StatefulBuilder(
              builder: (context, setState) => AlertDialog(
                title: const Text("Add Task"),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<String>(
                      decoration: const InputDecoration(labelText: "Project"),
                      value: selectedProject,
                      items: projectProvider.projects
                          .map((p) => DropdownMenuItem(
                                value: p.name,
                                child: Text(p.name),
                              ))
                          .toList(),
                      onChanged: (v) {
                        setState(() {
                          selectedProject = v;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: taskController,
                      decoration: const InputDecoration(labelText: "Task Name"),
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Cancel"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (taskController.text.isNotEmpty &&
                          selectedProject != null) {
                        taskProvider.addTask(
                            taskController.text.trim(), selectedProject!);
                        Navigator.pop(context);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                                "Please select a project and enter task name"),
                          ),
                        );
                      }
                    },
                    child: const Text("Add"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
