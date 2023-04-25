import 'package:hive/hive.dart';

part 'medicine.g.dart';

@HiveType(typeId: 1)
class Medicine extends HiveObject {
  Medicine({required this.id, required this.name, required this.imagePath});

  @HiveField(0)
  final int id;
  // Auto Increment 활용 예정

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String imagePath;

  @override
  String toString() {
    return '{id: $id, name: $name, imagePath: $imagePath}';
  }
}
