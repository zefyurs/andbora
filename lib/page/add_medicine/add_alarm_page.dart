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
import 'package:permission_handler/permission_handler.dart';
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
              showPermissonDenied(context, permisson: '알람');

              String? imageFilePath;
              if (medicineImage != null) {
                imageFilePath = await saveImageToLocalDirectory(medicineImage!);
              }

              final medicine = Medicine(
                id: medicineRepository.newId,
                // id: 1,
                name: medicineName,
                imagePath: imageFilePath ?? "",
              );
              medicineRepository.addMedicine(medicine);

              Navigator.popUntil(context, (route) => route.isFirst);
            },
            text: "완료"));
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
                style: TextButton.styleFrom(textStyle: Theme.of(context).textTheme.subtitle2),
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
                      textStyle: Theme.of(context).textTheme.subtitle1, primary: Colors.white, onPrimary: Colors.black),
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
                            textStyle: Theme.of(context).textTheme.subtitle1,
                            primary: Colors.black,
                            onPrimary: Colors.white),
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
          textStyle: Theme.of(context).textTheme.subtitle1),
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
