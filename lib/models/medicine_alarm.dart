class MedicineAlarm {
  MedicineAlarm(this.id, this.name, this.imagePath, this.alarmTime, this.key);
  final int id;
  final String name;
  final String imagePath;
  final String alarmTime;
  // 삭제를 위한 키값 추가
  final int key;
}
