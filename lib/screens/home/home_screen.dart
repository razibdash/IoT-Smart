import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routes/app_routes.dart';
import '../../services/auth_service.dart';
import '../../services/device_service.dart';
import '../../widgets/ad_banner_placeholder.dart';
import '../../widgets/device_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final devices = context.watch<DeviceService>().devices;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Devices'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.profile),
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.settings),
          ),
        ],
      ),
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ListTile(
                title: Text(
                  context.watch<AuthService>().currentUser?.name ?? 'Guest',
                ),
                subtitle: Text(
                  context.watch<AuthService>().currentUser?.email ?? '',
                ),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Log out'),
                onTap: () {
                  context.read<AuthService>().logout();
                  Navigator.of(
                    context,
                  ).pushNamedAndRemoveUntil(AppRoutes.login, (_) => false);
                },
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),
          const AdBannerPlaceholder(),
          Expanded(
            child: devices.isEmpty
                ? _EmptyState(
                    onAddDevice: () =>
                        Navigator.pushNamed(context, AppRoutes.addDevice),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    itemCount: devices.length,
                    itemBuilder: (context, index) =>
                        DeviceCard(device: devices[index]),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, AppRoutes.addDevice),
        icon: const Icon(Icons.add),
        label: const Text('Add Device'),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onAddDevice;

  const _EmptyState({required this.onAddDevice});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.router_outlined, size: 64, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          const Text('No devices yet'),
          const SizedBox(height: 16),
          FilledButton(onPressed: onAddDevice, child: const Text('Add a Device')),
        ],
      ),
    );
  }
}
