class AlarmModel {
  int hour;
  int minute;
  bool isActive;

  AlarmModel({
    required this.hour,
    required this.minute,
    this.isActive = true,
  });
}
