import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routes/app_routes.dart';
import '../../services/device_service.dart';
import '../../widgets/ad_banner_placeholder.dart';
import '../../widgets/section_title.dart';

class DeviceDetailsScreen extends StatelessWidget {
  final String deviceId;

  const DeviceDetailsScreen({super.key, required this.deviceId});

  @override
  Widget build(BuildContext context) {
    final device = context.watch<DeviceService>().deviceById(deviceId);

    if (device == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Device')),
        body: const Center(child: Text('Device not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(device.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Icon(
                    Icons.router,
                    size: 56,
                    color: device.isOn
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    device.isOn ? 'ON' : 'OFF',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  Text(device.isOnline ? 'Online' : 'Offline'),
                  const SizedBox(height: 16),
                  const AdBannerPlaceholder(
                    margin: EdgeInsets.only(bottom: 12),
                  ),
                  Switch(
                    value: device.isOn,
                    onChanged: (_) =>
                        context.read<DeviceService>().togglePower(device.id),
                  ),
                  const AdBannerPlaceholder(margin: EdgeInsets.only(top: 12)),
                  if (device.autoOffAt != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        'Auto-off at '
                        '${device.autoOffAt!.hour.toString().padLeft(2, '0')}:'
                        '${device.autoOffAt!.minute.toString().padLeft(2, '0')}',
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SectionTitle('Manage'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.timer_outlined),
                  title: const Text('Timer'),
                  subtitle: const Text('Automatically turn off after a delay'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.timer,
                    arguments: device.id,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.schedule_outlined),
                  title: const Text('Schedule'),
                  subtitle: const Text('Recurring daily ON/OFF rules'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.schedule,
                    arguments: device.id,
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.people_outline),
                  title: const Text('Sharing'),
                  subtitle: const Text('Give family or office access'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.sharing,
                    arguments: device.id,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
