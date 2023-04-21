import 'dart:io';

import 'package:andbora/components/dory_constants.dart';
import 'package:andbora/components/dory_wigets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'components/add_page_widget.dart';

class AddAlarmPage extends StatefulWidget {
  const AddAlarmPage({super.key, required this.medicineImage, required this.medicineName});
  final File? medicineImage;
  final String medicineName;

  @override
  State<AddAlarmPage> createState() => _AddAlarmPageState();
}

class _AddAlarmPageState extends State<AddAlarmPage> {
  final _alarms = <String>{'08:00', '13:00', '19:00'};
  // * 시분의 중복 검사를 위해 DateTime이 아닌 String으로 설정
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(),
        body: AddPageBody(children: <Widget>[
          Text("매일 복약 잊지 말아요!", style: Theme.of(context).textTheme.headlineLarge),
          const SizedBox(height: largeSpace),
          Expanded(
              child: ListView(
            children: alarmWidgets, // getter를 반환??
          ))
        ]),
        bottomNavigationBar: BottomSubmitButton(onPressed: () {}, text: "완료"));
  }

  List<Widget> get alarmWidgets {
    final children = <Widget>[];
    children.addAll(_alarms.map((alarmTimes) => AlarmBox(
        time: alarmTimes,
        onPressedMinus: () {
          setState(() {
            _alarms.remove(alarmTimes);
          });
        })));
    children.add(AddAlarmButton(onPressed: () {
      setState(() {
        final now = DateTime.now();
        final nowTime = DateFormat('HH:mm').format(now);
        _alarms.add(nowTime);
      });
    }));
    return children;
  }
}

class AlarmBox extends StatelessWidget {
  const AlarmBox({
    super.key,
    required this.time,
    required this.onPressedMinus,
  });

  final String time;
  final VoidCallback onPressedMinus;
  @override
  Widget build(BuildContext context) {
    // * 시간을 DateTime으로 변환 후, TimePickerBottomSheet에 전달
    // *
    final initTime = DateFormat('HH:mm').parse(time);
    return Row(
      children: [
        Expanded(flex: 1, child: IconButton(onPressed: onPressedMinus, icon: const Icon(CupertinoIcons.minus_circled))),
        Expanded(
            flex: 5,
            child: TextButton(
                style: TextButton.styleFrom(textStyle: Theme.of(context).textTheme.subtitle2),
                onPressed: () {
                  showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return TimePickerBottomSheet(initialDateTime: initTime);
                      });
                },
                child: Text(time))),
      ],
    );
  }
}

class TimePickerBottomSheet extends StatelessWidget {
  const TimePickerBottomSheet({
    super.key,
    required this.initialDateTime,
  });
  final DateTime initialDateTime;

  @override
  Widget build(BuildContext context) {
    return BottomSheetBody(
      children: [
        SizedBox(
          height: 200,
          child: CupertinoDatePicker(
            initialDateTime: initialDateTime,
            onDateTimeChanged: (dateTime) {},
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
                  onPressed: () {},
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
                        onPressed: () {},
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
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 6),
          textStyle: Theme.of(context).textTheme.subtitle1),
      onPressed: onPressed,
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
