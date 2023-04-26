import 'package:andbora/components/dory_theme.dart';
import 'package:andbora/page/add_medicine/add_medicine_page.dart';
import 'package:andbora/page/history/history_page.dart';
import 'package:andbora/page/today/today_page.dart';
import 'package:andbora/repositories/dory_hive.dart';
import 'package:andbora/repositories/medicine_repository.dart';
import 'package:andbora/services/dory_notification_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

final hive = DoryHive();
final medicineRepository = MedicineRepository();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  _initNotiSetting();

  final notification = DoryNotificationService();
  await notification.initializeTimeZone();
  await notification.initializeNotification();

  await hive.initializeHive();
  runApp(const MyApp());
}

final flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

void _initNotiSetting() async {
  const initializationSettingsAndroid = AndroidInitializationSettings('@mipmap/ic_launcher');

  const initializationSettingsIOS = DarwinInitializationSettings(
    requestAlertPermission: false,
    requestBadgePermission: false,
    requestSoundPermission: false,
  );

  const initializationSettings = InitializationSettings(
    android: initializationSettingsAndroid,
    iOS: initializationSettingsIOS,
  );

  await flutterLocalNotificationsPlugin.initialize(
    initializationSettings,
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      // * 기기의 폰트 크기를 고려하지 않고, 1.0으로 고정
      builder: ((context, child) =>
          MediaQuery(data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0), child: child!)),
      theme: DoryThemes.lightTheme,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  final _pages = [
    const TodayPage(),
    const HistoryPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SafeArea(child: _pages[_currentIndex]),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            _onAddMedicine();
          },
          child: const Icon(CupertinoIcons.add)),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _buildButtonAppBar(),
    );
  }

  BottomAppBar _buildButtonAppBar() {
    return BottomAppBar(
      elevation: 0,
      child: SizedBox(
          height: kBottomNavigationBarHeight,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              CupertinoButton(
                  onPressed: () {
                    _onCurrentPage(0);
                  },
                  child: Icon(
                    CupertinoIcons.check_mark,
                    color: _currentIndex == 0 ? Colors.red : Colors.black,
                  )),
              CupertinoButton(
                  onPressed: () {
                    _onCurrentPage(1);
                  },
                  child: Icon(CupertinoIcons.list_bullet, color: _currentIndex == 1 ? Colors.red : Colors.black)),
            ],
          )),
    );
  }

  void _onCurrentPage(int pageIndex) {
    setState(() {
      _currentIndex = pageIndex;
    });
  }

  void _onAddMedicine() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddMedicinePage()),
    );
  }
}
