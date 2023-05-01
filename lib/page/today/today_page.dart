import 'dart:io';

import 'package:andbora/components/dory_page_route.dart';
import 'package:andbora/models/medicine_alarm.dart';
import 'package:andbora/page/bottom_sheet/time_setting_bottomsheet.dart';
import 'package:andbora/page/today/today_empty_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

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
                return Column(
                  children: [
                    MedicineListTile(medicineAlarm: medicineAlarms[index]),
                  ],
                );
              }),
        ),
        const Divider(
          height: 1,
          thickness: 1.0,
        ),
      ],
    );
  }
}

class MedicineListTile extends StatelessWidget {
  const MedicineListTile({
    super.key,
    required this.medicineAlarm,
  });
  final MedicineAlarm medicineAlarm;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: medicineAlarm.imagePath == null
              ? null
              : () {
                  Navigator.push(context, FadePageRoute(page: ImageDetailPage(medicineAlarm: medicineAlarm)));
                },
          child: CircleAvatar(
            radius: 40,
            foregroundImage: medicineAlarm.imagePath == null ? null : FileImage(File(medicineAlarm.imagePath)),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '🕰️ ${medicineAlarm.alarmTime}',
              ),
              const SizedBox(height: 6),
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(medicineAlarm.name),
                  TileActionButton(onTap: () {}, title: '지금'),
                  const Text('I'),
                  TileActionButton(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) => TimeSettingButtomSheet(
                            initialTime: medicineAlarm.alarmTime,
                          ),
                        ).then((value) => print(value));
                      },
                      title: '아까'),
                  const Text('먹었어요'),
                ],
              )
            ],
          ),
        ),
        CupertinoButton(
            onPressed: () {
              medicineRepository.deleteMedicine(medicineAlarm.key);
            },
            child: const Icon(CupertinoIcons.ellipsis_vertical))
      ],
    );
  }
}

class ImageDetailPage extends StatelessWidget {
  const ImageDetailPage({
    super.key,
    required this.medicineAlarm,
  });

  final MedicineAlarm medicineAlarm;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: const CloseButton(),
        ),
        body: Center(child: Image.file(File(medicineAlarm.imagePath))));
  }
}

class TileActionButton extends StatelessWidget {
  const TileActionButton({super.key, required this.onTap, required this.title});

  final VoidCallback onTap;
  final String title;

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(fontSize: 16, fontWeight: FontWeight.w500);

    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(title, style: textStyle),
      ),
    );
  }
}
