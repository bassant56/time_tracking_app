import 'package:hive/hive.dart';
part 'time_entry.g.dart';

@HiveType(typeId: 2)
class TimeEntry extends HiveObject {
  @HiveField(0)
  String project;
  @HiveField(1)
  String task;
  @HiveField(2)
  double totalTime;
  @HiveField(3)
  DateTime date;
  @HiveField(4)
  String notes;

  TimeEntry({
    required this.project,
    required this.task,
    required this.totalTime,
    required this.date,
    required this.notes,
  });
}
