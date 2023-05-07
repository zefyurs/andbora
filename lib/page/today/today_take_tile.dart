import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';

import '../../components/dory_page_route.dart';
import '../../main.dart';
import '../../models/medicine_alarm.dart';
import '../../models/medicine_history.dart';
import '../bottom_sheet/time_setting_bottomsheet.dart';
import 'image_detail_page.dart';

class BeforeTakeTile extends StatelessWidget {
  const BeforeTakeTile({
    super.key,
    required this.medicineAlarm,
  });
  final MedicineAlarm medicineAlarm;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _MedicineImageButton(medicineAlarm: medicineAlarm),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: _buildTileBody(context),
          ),
        ),
        _MoreButton(medicineAlarm: medicineAlarm)
      ],
    );
  }

  List<Widget> _buildTileBody(BuildContext context) {
    return [
      Text(
        '🕰️ ${medicineAlarm.alarmTime}',
      ),
      const SizedBox(height: 6),
      Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(medicineAlarm.name),
          TileActionButton(
              onTap: () {
                historyRepository.addHistory(MedicineHistory(
                  medicineId: medicineAlarm.id,
                  alarmTime: medicineAlarm.alarmTime,
                  takeTime: DateTime.now(),
                ));
              },
              title: '지금'),
          const Text('I'),
          TileActionButton(onTap: () => _onPreviousTake(context), title: '아까'),
          const Text('먹었어요'),
        ],
      )
    ];
  }

  void _onPreviousTake(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => TimeSettingButtomSheet(
        initialTime: medicineAlarm.alarmTime,
      ),
    ).then((takeDateTime) {
      if (takeDateTime == null || takeDateTime is! DateTime) return;
      historyRepository.addHistory(MedicineHistory(
        medicineId: medicineAlarm.id,
        alarmTime: medicineAlarm.alarmTime,
        takeTime: takeDateTime,
      ));
    });
  }
}

class AfterTakeTile extends StatelessWidget {
  const AfterTakeTile({
    super.key,
    required this.medicineAlarm,
    required this.medicineHistory,
  });
  final MedicineAlarm medicineAlarm;
  final MedicineHistory medicineHistory;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Stack(
          children: [
            _MedicineImageButton(medicineAlarm: medicineAlarm),
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.green.withOpacity(0.7),
              child: const Icon(
                CupertinoIcons.check_mark,
                color: Colors.white,
              ),
            )
          ],
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: _buildTileBody(context),
          ),
        ),
        _MoreButton(medicineAlarm: medicineAlarm)
      ],
    );
  }

  List<Widget> _buildTileBody(BuildContext context) {
    return [
      Text.rich(
        TextSpan(text: '🌟 ${medicineAlarm.alarmTime} → ', children: [
          TextSpan(
            text: takeTimeStr,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ]),
      ),
      const SizedBox(height: 6),
      Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(medicineAlarm.name),
          TileActionButton(
            onTap: () => _onTap(context),
            title: DateFormat('HH시 mm분에').format(medicineHistory.takeTime),
          ),
          const Text('먹었어요'),
        ],
      )
    ];
  }

  String get takeTimeStr => DateFormat('HH:mm').format(medicineHistory.takeTime);

  void _onTap(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => TimeSettingButtomSheet(
        initialTime: takeTimeStr,
        submitTitle: '수정',
        bottomWidget: TextButton(
            onPressed: () {
              historyRepository.deleteHistory(medicineHistory.key);
              Navigator.pop(context);
            },
            child: const Text('복용 시간을 지우고 싶어요.')),
      ),
    ).then((takeDateTime) {
      if (takeDateTime == null || takeDateTime is! DateTime) return;
      historyRepository.updateHistory(
          key: medicineHistory.key,
          history: MedicineHistory(
            medicineId: medicineAlarm.id,
            alarmTime: medicineAlarm.alarmTime,
            takeTime: takeDateTime,
          ));
    });
  }
}

class _MoreButton extends StatelessWidget {
  const _MoreButton({
    super.key,
    required this.medicineAlarm,
  });

  final MedicineAlarm medicineAlarm;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
        onPressed: () {
          medicineRepository.deleteMedicine(medicineAlarm.key);
        },
        child: const Icon(CupertinoIcons.ellipsis_vertical));
  }
}

class _MedicineImageButton extends StatelessWidget {
  const _MedicineImageButton({
    super.key,
    required this.medicineAlarm,
  });

  final MedicineAlarm medicineAlarm;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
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
    );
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
