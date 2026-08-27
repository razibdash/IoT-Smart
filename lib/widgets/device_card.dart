import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/routes/app_routes.dart';
import '../models/device_model.dart';
import '../services/device_service.dart';

class DeviceCard extends StatelessWidget {
  final DeviceModel device;

  const DeviceCard({super.key, required this.device});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: () => Navigator.pushNamed(
          context,
          AppRoutes.deviceDetails,
          arguments: device.id,
        ),
        leading: CircleAvatar(
          backgroundColor: device.isOnline
              ? Colors.green.shade100
              : Colors.grey.shade300,
          child: Icon(
            Icons.router,
            color: device.isOnline ? Colors.green.shade800 : Colors.grey,
          ),
        ),
        title: Text(device.name),
        subtitle: Text(device.isOnline ? 'Online' : 'Offline'),
        trailing: Switch(
          value: device.isOn,
          onChanged: device.isOnline
              ? (_) => context.read<DeviceService>().togglePower(device.id)
              : null,
        ),
      ),
    );
  }
}
