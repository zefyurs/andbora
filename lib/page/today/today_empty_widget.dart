import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TodayEmpty extends StatelessWidget {
  const TodayEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(fontSize: 18, color: Colors.red.shade900);

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        const Center(child: Text('추가된 약이 없습니다.')),
        const SizedBox(
          height: 10,
        ),
        Text(
          '약을 추가해주세요.',
          style: textStyle,
        ),
        const SizedBox(
          height: 10,
        ),
        const Icon(CupertinoIcons.arrow_down),
        const SizedBox(height: 30)
      ],
    );
  }
}
