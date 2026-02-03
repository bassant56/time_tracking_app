import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'project_screen.dart';
import 'task_screen.dart';
import '../widgets/entry_tile.dart';
import '../widgets/empty_state.dart';
import '../providers/time_entry_provider.dart';
import 'add_entry_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final timeEntryProvider = Provider.of<TimeEntryProvider>(context);
    final entries = timeEntryProvider.entries;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Time Tracker"),
      ),
      body: entries.isEmpty
          ? const EmptyState("No time entries yet")
          : ListView(
              children: entries
                  .map((entry) => EntryTile(
                        entry: entry,
                        onDelete: () {
                          timeEntryProvider.deleteEntry(entry);
                        },
                      ))
                  .toList(),
            ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(child: Text("Menu")),
            ListTile(
              title: const Text("Projects"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProjectScreen()),
                );
              },
            ),
            ListTile(
              title: const Text("Tasks"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TaskScreen()),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEntryScreen()),
          );
        },
      ),
    );
  }
}
