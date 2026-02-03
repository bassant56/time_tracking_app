import 'package:flutter/material.dart';
import '../models/time_entry.dart';

class EntryTile extends StatelessWidget {
  final TimeEntry entry;
  final VoidCallback onDelete;

  const EntryTile({super.key, required this.entry, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text("${entry.project} - ${entry.task}"),
      subtitle: Text("${entry.totalTime}h on ${entry.date}"),
      trailing: IconButton(
        icon: const Icon(Icons.delete),
        onPressed: onDelete,
      ),
    );
  }
}
