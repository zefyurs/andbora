import 'package:andbora/models/medicine.dart';
import 'package:hive_flutter/hive_flutter.dart';

class DoryHive {
  Future<void> initializeHive() async {
    await Hive.initFlutter();
    Hive.registerAdapter<Medicine>(MedicineAdapter());
    await Hive.openBox<Medicine>(DoryHiveBox.medicine);
  }
}

class DoryHiveBox {
  static const String medicine = 'medicines1';
}
