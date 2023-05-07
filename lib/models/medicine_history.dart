import 'package:hive/hive.dart';

part 'medicine_history.g.dart';

@HiveType(typeId: 2)

// Key 값을 받아오기 위해서 Hive
class MedicineHistory extends HiveObject {
  MedicineHistory({required this.medicineId, required this.alarmTime, required this.takeTime});

  @HiveField(0)
  final int medicineId;
  // Auto Increment 활용 예정

  @HiveField(1)
  final String alarmTime;

  @HiveField(2)
  final DateTime takeTime;

  @override
  String toString() {
    return 'MedicineHistory(medicineId: $medicineId, alamTime: $alarmTime, takeTime: $takeTime';
  }
}

// flutter packages pub run build_runner build