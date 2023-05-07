import 'dart:developer';

import 'package:andbora/repositories/dory_hive.dart';
import 'package:hive/hive.dart';

import '../models/medicine_history.dart';

class MedicineHistoryRepository {
  Box<MedicineHistory>? _historyBox;

  // *_medicineBox에 바로 Hive.box를 할당하지 않고, getter를 통해 할당하는 이유는
  // *Hive.box를 바로 할당하면, Hive.box가 초기화되기 전에 호출될 수 있기 때문이다.
  // *이렇게 getter를 통해 할당하면, Hive.box가 초기화된 후에 호출된다.
  // *이렇게 하면, Hive.box가 초기화되기 전에 호출되는 문제를 해결할 수 있다.
  // *이렇게 getter를 통해 할당하는 것을 lazy initialization이라고 한다.

  Box<MedicineHistory> get historyBox {
    _historyBox ??= Hive.box<MedicineHistory>(DoryHiveBox.medicineHistory);
    return _historyBox!;
  }

  void addHistory(MedicineHistory history) async {
    int key = await historyBox.add(history);
    log('[addHistory] add (key: $key, $history)');
    log('result : ${historyBox.values.toList()}');
  }

  void deleteHistory(int key) async {
    await historyBox.delete(key);

    log('[deleteHistory] delete (key: $key)');
    log('result : ${historyBox.values.toList()}');
  }

  void updateHistory({
    required int key,
    required MedicineHistory history,
  }) async {
    await historyBox.put(key, history);

    log('[updateHistory] update (key: $key, $history)');
    log('result : ${historyBox.values.toList()}');
  }
}
