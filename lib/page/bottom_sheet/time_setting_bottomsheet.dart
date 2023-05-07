import 'package:andbora/components/dory_constants.dart';
import 'package:andbora/components/dory_wigets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TimeSettingButtomSheet extends StatelessWidget {
  const TimeSettingButtomSheet({
    super.key,
    required this.initialTime,
    this.submitTitle = '선택',
    this.bottomWidget,
  });
  final String initialTime;
  final String submitTitle;
  final Widget? bottomWidget;
  // final AddMedicineService service;

  @override
  Widget build(BuildContext context) {
    final intialTimeData = DateFormat('HH:mm').parse(initialTime);
    final now = DateTime.now();
    final initialDateTime = DateTime(now.year, now.month, now.day, intialTimeData.hour, intialTimeData.minute);
    DateTime setDateTimes = initialDateTime;

    return BottomSheetBody(
      children: [
        SizedBox(
          height: 200,
          child: CupertinoDatePicker(
            initialDateTime: initialDateTime,
            onDateTimeChanged: (dateTime) {
              setDateTimes = dateTime;
            },
            mode: CupertinoDatePickerMode.time,
          ),
        ),
        const SizedBox(height: 8),
        if (bottomWidget != null) bottomWidget!,
        if (bottomWidget != null)
          const SizedBox(
            height: 20,
          ),
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: submitButtonHeight,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.black,
                      backgroundColor: Colors.white,
                      textStyle: Theme.of(context).textTheme.titleMedium),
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
                            foregroundColor: Colors.white,
                            backgroundColor: Colors.black,
                            textStyle: Theme.of(context).textTheme.titleMedium),
                        onPressed: () {
                          Navigator.pop(context, setDateTimes);
                        },
                        child: Text(submitTitle)))),
          ],
        ),
      ],
    );
  }
}
