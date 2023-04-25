import 'dart:developer';

import 'package:andbora/models/medicine.dart';
import 'package:andbora/repositories/dory_hive.dart';
import 'package:hive/hive.dart';

class MedicineRepository {
  Box<Medicine>? _medicineBox;

  // *_medicineBox에 바로 Hive.box를 할당하지 않고, getter를 통해 할당하는 이유는
  // *Hive.box를 바로 할당하면, Hive.box가 초기화되기 전에 호출될 수 있기 때문이다.
  // *이렇게 getter를 통해 할당하면, Hive.box가 초기화된 후에 호출된다.
  // *이렇게 하면, Hive.box가 초기화되기 전에 호출되는 문제를 해결할 수 있다.
  // *이렇게 getter를 통해 할당하는 것을 lazy initialization이라고 한다.

  Box<Medicine> get medicineBox {
    _medicineBox ??= Hive.box<Medicine>(DoryHiveBox.medicine);
    return _medicineBox!;
  }

  void addMedicine(Medicine medicine) async {
    int key = await medicineBox.add(medicine);
    log('[addMedicine] add (key: $key, $medicine)');
    log('result : ${medicineBox.values.toList()}');
  }

  void deleteMedicine(int key) async {
    await medicineBox.delete(key);

    log('[deleteMedicine] delete (key: $key)');
    log('result : ${medicineBox.values.toList()}');
  }

  void updateMedicine({
    required int key,
    required Medicine medicine,
  }) async {
    await medicineBox.put(key, medicine);

    log('[updateMedicine] update (key: $key, $medicine)');
    log('result : ${medicineBox.values.toList()}');
  }

  int get newId {
    final lastId = medicineBox.values.isEmpty ? 0 : medicineBox.values.last.id;
    return lastId + 1;
  }
}
