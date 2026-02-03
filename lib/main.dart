import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/project.dart';
import 'models/task.dart';
import 'models/time_entry.dart';
import 'providers/project_provider.dart';
import 'providers/task_provider.dart';
import 'providers/time_entry_provider.dart';
import 'screens/home_screen.dart';
import 'screens/project_screen.dart';
import 'screens/task_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  Hive.registerAdapter(ProjectAdapter());
  Hive.registerAdapter(TaskAdapter());
  Hive.registerAdapter(TimeEntryAdapter());

  await Hive.openBox<Project>('projects');
  await Hive.openBox<Task>('tasks');
  await Hive.openBox<TimeEntry>('entries');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProjectProvider()),
        ChangeNotifierProvider(create: (_) => TaskProvider()),
        ChangeNotifierProvider(create: (_) => TimeEntryProvider()),
      ],
      child: MaterialApp(
        title: 'Time Tracker',
        theme: ThemeData(primarySwatch: Colors.blue),
        routes: {
          '/': (_) => const HomeScreen(),
          '/projects': (_) => const ProjectScreen(),
          '/tasks': (_) => const TaskScreen(),
        },
      ),
    );
  }
}
