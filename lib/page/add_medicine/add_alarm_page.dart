import 'dart:io';

import 'package:andbora/components/dory_constants.dart';
import 'package:andbora/components/dory_wigets.dart';
import 'package:andbora/main.dart';
import 'package:andbora/models/medicine.dart';
import 'package:andbora/services/add_medicine_service.dart';
import 'package:andbora/services/dory_file_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'components/add_page_widget.dart';

class AddAlarmPage extends StatelessWidget {
  AddAlarmPage({super.key, required this.medicineImage, required this.medicineName});
  final File? medicineImage;
  final String medicineName;

  final service = AddMedicineService();

  // * 시분의 중복 검사를 위해 DateTime이 아닌 String으로 설정
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: AddPageBody(children: <Widget>[
        Text("매일 복약 잊지 말아요!", style: Theme.of(context).textTheme.headlineLarge),
        const SizedBox(height: largeSpace),
        Expanded(
            // SetState가 아닌 listener로 화면 change
            child: AnimatedBuilder(
                animation: service,
                builder: (context, _) {
                  return ListView(
                    children: alarmWidgets, // getter를 반환??
                  );
                }))
      ]),
      bottomNavigationBar: BottomSubmitButton(
        onPressed: () async {
          bool result = false;

          // 1. add alarm
          for (var alarm in service.alarms) {
            result = await notification.addNotification(
              medicineId: medicineRepository.newId,
              alarmTimeStr: alarm,
              title: '$alarm 약 먹을 시간이예요',
              body: '$medicineName 약 먹을 시간이예요',
            );
            if (!result) {
              return showPermissonDenied(context, permisson: '알람');
            }
          }

          // 2. save image (local dir)
          String? imageFilePath;
          if (medicineImage != null) {
            imageFilePath = await saveImageToLocalDirectory(medicineImage!);
          }

          // 3. add medicine model (local DB, hive)
          final medicine = Medicine(
            id: medicineRepository.newId,
            name: medicineName,
            imagePath: imageFilePath ?? "",
            alarms: service.alarms.toList(),
          );
          medicineRepository.addMedicine(medicine);

          Navigator.popUntil(context, (route) => route.isFirst);
        },
        text: "완료",
      ),
    );
  }

  List<Widget> get alarmWidgets {
    final children = <Widget>[];
    children.addAll(service.alarms.map((alarmTime) => AlarmBox(time: alarmTime, service: service)));
    children.add(AddAlarmButton(service: service));
    return children;
  }
}

class AlarmBox extends StatelessWidget {
  const AlarmBox({
    super.key,
    required this.time,
    required this.service,
  });

  final String time;
  final AddMedicineService service;
  @override
  Widget build(BuildContext context) {
    // * 시간을 DateTime으로 변환 후, TimePickerBottomSheet에 전달
    // *
    return Row(
      children: [
        Expanded(
            flex: 1,
            child: IconButton(
                onPressed: () {
                  service.removeAlarm(time);
                },
                icon: const Icon(CupertinoIcons.minus_circled))),
        Expanded(
            flex: 5,
            child: TextButton(
                style: TextButton.styleFrom(textStyle: Theme.of(context).textTheme.titleSmall),
                onPressed: () {
                  showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return TimePickerBottomSheet(
                          initialTime: time,
                          service: service,
                        );
                      });
                },
                child: Text(time))),
      ],
    );
  }
}

class TimePickerBottomSheet extends StatelessWidget {
  TimePickerBottomSheet({
    super.key,
    required this.initialTime,
    required this.service,
  });
  final String initialTime;
  final AddMedicineService service;
  DateTime? _setDateTimes;

  @override
  Widget build(BuildContext context) {
    final initialDateTime = DateFormat('HH:mm').parse(initialTime);

    return BottomSheetBody(
      children: [
        SizedBox(
          height: 200,
          child: CupertinoDatePicker(
            initialDateTime: initialDateTime,
            onDateTimeChanged: (dateTime) {
              _setDateTimes = dateTime;
            },
            mode: CupertinoDatePickerMode.time,
          ),
        ),
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: submitButtonHeight,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.black, backgroundColor: Colors.white, textStyle: Theme.of(context).textTheme.titleMedium),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("취소"),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
                child: SizedBox(
                    height: submitButtonHeight,
                    child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.white, backgroundColor: Colors.black, textStyle: Theme.of(context).textTheme.titleMedium),
                        onPressed: () {
                          service.setAlarm(prevTime: initialTime, setTime: _setDateTimes ?? initialDateTime);
                          Navigator.pop(context);
                        },
                        child: const Text("선택")))),
          ],
        ),
      ],
    );
  }
}

class AddAlarmButton extends StatelessWidget {
  const AddAlarmButton({
    super.key,
    required this.service,
  });

  final AddMedicineService service;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 6),
          textStyle: Theme.of(context).textTheme.titleMedium),
      onPressed: service.addNowAlarm,
      child: Row(
        children: const [
          Expanded(flex: 1, child: Icon(CupertinoIcons.plus_circle_fill)),
          Expanded(flex: 5, child: Center(child: Text("복용시간 추가"))),
        ],
      ),
    );
  }
}

// medicineImage == null ? Container() : Image.file(medicineImage!),
// Text(medicineName),
