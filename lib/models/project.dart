import 'package:hive/hive.dart';
part 'project.g.dart';

@HiveType(typeId: 0)
class Project extends HiveObject {
  @HiveField(0)
  String name;

  Project(this.name);
}
