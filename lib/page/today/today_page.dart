import 'package:andbora/models/medicine_history.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'today_empty_widget.dart';
import 'today_take_tile.dart';
import '../../models/medicine_alarm.dart';
import '../../main.dart';
import '../../models/medicine.dart';

class TodayPage extends StatelessWidget {
  const TodayPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '오늘 복용할 약은?',
          style: TextStyle(fontSize: 30),
        ),
        const SizedBox(height: 20),
        Expanded(
            child: ValueListenableBuilder(
          // * medicineBox의 변화를 감지하여, builder를 호출
          valueListenable: medicineRepository.medicineBox.listenable(),
          builder: _bulidMedicineListView,
        )),
      ],
    );
  }

  Widget _bulidMedicineListView(context, Box<Medicine> box, _) {
    final medicines = box.values.toList();
    final medicineAlarms = <MedicineAlarm>[];
    if (medicines.isEmpty) {
      return const TodayEmpty();
    }
    for (var medicine in medicines) {
      for (var alarm in medicine.alarms) {
        medicineAlarms.add(MedicineAlarm(
          medicine.id,
          medicine.name,
          medicine.imagePath,
          alarm,
          medicine.key,
        ));
      }
    }

    return Column(
      children: [
        const Divider(height: 1, thickness: 1.0),
        Expanded(
          child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 10),
              separatorBuilder: (context, index) => const Divider(
                    height: 20,
                    color: Colors.white,
                  ),
              itemCount: medicineAlarms.length,
              itemBuilder: (context, index) {
                return _buildListTile(medicineAlarms[index]);
              }),
        ),
        const Divider(
          height: 1,
          thickness: 1.0,
        ),
      ],
    );
  }

  Widget _buildListTile(MedicineAlarm medicineAlarm) {
    return ValueListenableBuilder(
        // * medicineBox의 변화를 감지하여, builder를 호출
        valueListenable: historyRepository.historyBox.listenable(),
        builder: (context, Box<MedicineHistory> historyBox, _) {
          if (historyBox.values.isEmpty) {
            print('박스가 비어있을때 beforeTakeTile 호출');
            return BeforeTakeTile(medicineAlarm: medicineAlarm);
          }

          final todayTakeHistory = historyBox.values.singleWhere(
            (history) =>
                history.medicineId == medicineAlarm.id &&
                history.alarmTime == medicineAlarm.alarmTime &&
                isToday(history.takeTime, DateTime.now()),
            orElse: () => MedicineHistory(
              medicineId: -1,
              alarmTime: '',
              takeTime: DateTime.now(),
            ),
          );
          print(todayTakeHistory);
          if (todayTakeHistory.medicineId == -1 && todayTakeHistory.alarmTime == '') {
            return BeforeTakeTile(medicineAlarm: medicineAlarm);
          }

          return AfterTakeTile(medicineAlarm: medicineAlarm, medicineHistory: todayTakeHistory);
        });
  }

  bool isToday(DateTime source, DateTime destination) {
    return source.year == destination.year && source.month == destination.month && source.day == destination.day;
  }
}
