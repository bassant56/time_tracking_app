import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/time_entry.dart';

class TimeEntryProvider extends ChangeNotifier {
  final box = Hive.box<TimeEntry>('entries');

  List<TimeEntry> get entries => box.values.toList();

  Map<String, List<TimeEntry>> groupedByProject() {
    final Map<String, List<TimeEntry>> map = {};
    for (var e in entries) {
      map.putIfAbsent(e.project, () => []).add(e);
    }
    return map;
  }

  void addEntry(TimeEntry entry) {
    box.add(entry);
    notifyListeners();
  }

  void deleteEntry(TimeEntry entry) {
    entry.delete();
    notifyListeners();
  }
}
