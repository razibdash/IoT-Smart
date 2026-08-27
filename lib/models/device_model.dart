enum DeviceType { router, socket, other }

class SharedUser {
  final String id;
  final String name;
  final String email;
  final String role;

  const SharedUser({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });
}

class DeviceModel {
  final String id;
  String name;
  final DeviceType type;
  bool isOnline;
  bool isOn;
  DateTime? autoOffAt;
  List<SharedUser> sharedWith;

  DeviceModel({
    required this.id,
    required this.name,
    required this.type,
    this.isOnline = true,
    this.isOn = true,
    this.autoOffAt,
    List<SharedUser>? sharedWith,
  }) : sharedWith = sharedWith ?? [];
}
