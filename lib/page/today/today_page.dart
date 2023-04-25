import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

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
            child: ListView(
          children: [MedicineListTile()],
        )),
      ],
    );
  }
}

class MedicineListTile extends StatelessWidget {
  const MedicineListTile({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.amber,
      child: Row(
        children: [
          CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () {},
            child: const CircleAvatar(
              radius: 40,
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.white,
              height: 40,
              child: Column(
                children: const [
                  Text('약 이름'),
                  Text('복용 시간'),
                ],
              ),
            ),
          ),
          CupertinoButton(onPressed: () {}, child: const Icon(CupertinoIcons.ellipsis_vertical))
        ],
      ),
    );
  }
}
