class ScheduleModel {
  final String id;
  final String deviceId;
  Set<int> days; // 1 = Monday ... 7 = Sunday
  String onTime; // "HH:mm"
  String offTime; // "HH:mm"
  bool enabled;

  ScheduleModel({
    required this.id,
    required this.deviceId,
    required this.days,
    required this.onTime,
    required this.offTime,
    this.enabled = true,
  });
}
