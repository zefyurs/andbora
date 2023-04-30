import 'package:andbora/components/dory_theme.dart';
import 'package:andbora/page/add_medicine/add_medicine_page.dart';
import 'package:andbora/page/history/history_page.dart';
import 'package:andbora/page/home_page.dart';
import 'package:andbora/page/today/today_page.dart';
import 'package:andbora/repositories/dory_hive.dart';
import 'package:andbora/repositories/medicine_repository.dart';
import 'package:andbora/services/dory_notification_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

final hive = DoryHive();
final medicineRepository = MedicineRepository();
final notification = DoryNotificationService();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await notification.initializeTimeZone();
  await notification.initializeNotification();

  await hive.initializeHive();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      // * 기기의 폰트 크기를 고려하지 않고, 1.0으로 고정
      theme: DoryThemes.lightTheme,
      home: const HomePage(),
      builder: ((context, child) =>
          MediaQuery(data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0), child: child!)),
    );
  }
}
