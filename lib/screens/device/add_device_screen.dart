import 'package:flutter/material.dart';

import '../../core/routes/app_routes.dart';

class AddDeviceScreen extends StatelessWidget {
  const AddDeviceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Device')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Make sure your smart plug/router controller is powered on '
              'and in pairing mode (LED blinking).',
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () =>
                  Navigator.pushNamed(context, AppRoutes.blePairing),
              icon: const Icon(Icons.bluetooth_searching),
              label: const Text('Start Bluetooth Pairing'),
            ),
          ],
        ),
      ),
    );
  }
}
