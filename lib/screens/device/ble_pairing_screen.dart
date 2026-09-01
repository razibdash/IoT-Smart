import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/routes/app_routes.dart';
import '../../models/device_model.dart';
import '../../services/device_service.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/primary_button.dart';

enum _PairingStep { scanning, found, wifiSetup, registering, done }

class BlePairingScreen extends StatefulWidget {
  const BlePairingScreen({super.key});

  @override
  State<BlePairingScreen> createState() => _BlePairingScreenState();
}

class _BlePairingScreenState extends State<BlePairingScreen> {
  _PairingStep _step = _PairingStep.scanning;
  final _ssidController = TextEditingController(text: 'Home-WiFi');
  final _wifiPasswordController = TextEditingController();
  final _deviceNameController = TextEditingController(text: 'New Router');

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _step = _PairingStep.found);
    });
  }

  @override
  void dispose() {
    _ssidController.dispose();
    _wifiPasswordController.dispose();
    _deviceNameController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    setState(() => _step = _PairingStep.registering);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    context.read<DeviceService>().addDevice(
      _deviceNameController.text.trim().isEmpty
          ? 'New Router'
          : _deviceNameController.text.trim(),
      DeviceType.router,
    );
    setState(() => _step = _PairingStep.done);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pair Device')),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - 48,
              ),
              child: _buildStep(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStep() {
    switch (_step) {
      case _PairingStep.scanning:
        return const _StatusStep(
          icon: Icons.bluetooth_searching,
          message: 'Scanning for nearby devices…',
          showProgress: true,
        );
      case _PairingStep.found:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 56),
            const SizedBox(height: 16),
            const Text('Device found: CB2S-Relay-8821'),
            const SizedBox(height: 24),
            PrimaryButton(
              label: 'Connect',
              onPressed: () => setState(() => _step = _PairingStep.wifiSetup),
            ),
          ],
        );
      case _PairingStep.wifiSetup:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Wi-Fi & Device Setup',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            AppTextField(label: 'Device Name', controller: _deviceNameController),
            const SizedBox(height: 12),
            AppTextField(label: 'Wi-Fi Network (SSID)', controller: _ssidController),
            const SizedBox(height: 12),
            AppTextField(
              label: 'Wi-Fi Password',
              controller: _wifiPasswordController,
              obscureText: true,
            ),
            const SizedBox(height: 24),
            PrimaryButton(label: 'Register Device', onPressed: _register),
          ],
        );
      case _PairingStep.registering:
        return const _StatusStep(
          icon: Icons.cloud_upload_outlined,
          message: 'Registering device with cloud…',
          showProgress: true,
        );
      case _PairingStep.done:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 56),
            const SizedBox(height: 16),
            const Text('Device added successfully!'),
            const SizedBox(height: 24),
            PrimaryButton(
              label: 'Done',
              onPressed: () => Navigator.of(
                context,
              ).popUntil(ModalRoute.withName(AppRoutes.home)),
            ),
          ],
        );
    }
  }
}

class _StatusStep extends StatelessWidget {
  final IconData icon;
  final String message;
  final bool showProgress;

  const _StatusStep({
    required this.icon,
    required this.message,
    required this.showProgress,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 56, color: Theme.of(context).colorScheme.primary),
        const SizedBox(height: 16),
        Text(message, textAlign: TextAlign.center),
        if (showProgress) ...[
          const SizedBox(height: 24),
          const CircularProgressIndicator(),
        ],
      ],
    );
  }
}
