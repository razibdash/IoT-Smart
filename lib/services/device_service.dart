import 'package:flutter/foundation.dart';

import '../models/device_model.dart';
import '../models/schedule_model.dart';

class DeviceService extends ChangeNotifier {
  final List<DeviceModel> _devices = [
    DeviceModel(
      id: 'device-1',
      name: 'Living Room Router',
      type: DeviceType.router,
      isOnline: true,
      isOn: true,
    ),
  ];

  final List<ScheduleModel> _schedules = [];
  int _idCounter = 2;

  List<DeviceModel> get devices => List.unmodifiable(_devices);

  DeviceModel? deviceById(String id) {
    for (final device in _devices) {
      if (device.id == id) return device;
    }
    return null;
  }

  List<ScheduleModel> schedulesForDevice(String deviceId) {
    return _schedules.where((s) => s.deviceId == deviceId).toList();
  }

  DeviceModel addDevice(String name, DeviceType type) {
    final device = DeviceModel(
      id: 'device-${_idCounter++}',
      name: name,
      type: type,
      isOnline: true,
      isOn: true,
    );
    _devices.add(device);
    notifyListeners();
    return device;
  }

  void togglePower(String deviceId) {
    final device = deviceById(deviceId);
    if (device == null) return;
    device.isOn = !device.isOn;
    device.autoOffAt = null;
    notifyListeners();
  }

  void setAutoOff(String deviceId, Duration delay) {
    final device = deviceById(deviceId);
    if (device == null) return;
    device.autoOffAt = DateTime.now().add(delay);
    notifyListeners();
  }

  void cancelAutoOff(String deviceId) {
    final device = deviceById(deviceId);
    if (device == null) return;
    device.autoOffAt = null;
    notifyListeners();
  }

  ScheduleModel addSchedule(ScheduleModel schedule) {
    _schedules.add(schedule);
    notifyListeners();
    return schedule;
  }

  void removeSchedule(String scheduleId) {
    _schedules.removeWhere((s) => s.id == scheduleId);
    notifyListeners();
  }

  void toggleSchedule(String scheduleId) {
    for (final schedule in _schedules) {
      if (schedule.id == scheduleId) {
        schedule.enabled = !schedule.enabled;
        break;
      }
    }
    notifyListeners();
  }

  void shareDevice(String deviceId, SharedUser user) {
    final device = deviceById(deviceId);
    if (device == null) return;
    device.sharedWith.add(user);
    notifyListeners();
  }

  void revokeShare(String deviceId, String userId) {
    final device = deviceById(deviceId);
    if (device == null) return;
    device.sharedWith.removeWhere((u) => u.id == userId);
    notifyListeners();
  }
}
