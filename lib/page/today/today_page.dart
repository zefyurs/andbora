import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TodayPage extends StatelessWidget {
  TodayPage({super.key});

  final list = ['좌약', '타이레놀', '똥꼬아야치질약', '코골이는이제그만요'];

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
        const Divider(height: 1, thickness: 2.0),
        Expanded(
            child: ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: 10),
                separatorBuilder: (context, index) => const Divider(
                      height: 20,
                      color: Colors.white,
                    ),
                itemCount: list.length,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      MedicineListTile(name: list[index]),
                    ],
                  );
                })),
      ],
    );
  }
}

class MedicineListTile extends StatelessWidget {
  const MedicineListTile({
    super.key,
    required this.name,
  });
  final String name;

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(fontSize: 16, color: Colors.red.shade900);
    return Container(
      child: Row(
        children: [
          CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () {},
            child: const CircleAvatar(
              radius: 40,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '🕰️08:30',
                ),
                const SizedBox(height: 6),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(name),
                    TileActionButton(onTap: () {}, title: '지금'),
                    const Text('I'),
                    TileActionButton(onTap: () {}, title: '아까'),
                    const Text('먹었어요'),
                  ],
                )
              ],
            ),
          ),
          CupertinoButton(onPressed: () {}, child: const Icon(CupertinoIcons.ellipsis_vertical))
        ],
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
