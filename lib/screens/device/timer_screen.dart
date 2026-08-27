import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../services/device_service.dart';
import '../../widgets/primary_button.dart';

class TimerScreen extends StatefulWidget {
  final String deviceId;

  const TimerScreen({super.key, required this.deviceId});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  int _selectedMinutes = 30;

  static const _options = [5, 15, 30, 60, 120];

  @override
  Widget build(BuildContext context) {
    final device = context.watch<DeviceService>().deviceById(widget.deviceId);
    final hasActiveTimer = device?.autoOffAt != null;

    return Scaffold(
      appBar: AppBar(title: const Text('Timer')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Turn this device off automatically after:'),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children: _options
                  .map(
                    (minutes) => ChoiceChip(
                      label: Text(
                        minutes < 60 ? '$minutes min' : '${minutes ~/ 60} hr',
                      ),
                      selected: _selectedMinutes == minutes,
                      onSelected: (_) =>
                          setState(() => _selectedMinutes = minutes),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: 'Set Timer',
              onPressed: () {
                context.read<DeviceService>().setAutoOff(
                  widget.deviceId,
                  Duration(minutes: _selectedMinutes),
                );
              },
            ),
            if (hasActiveTimer) ...[
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => context.read<DeviceService>().cancelAutoOff(
                  widget.deviceId,
                ),
                child: const Text('Cancel Active Timer'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
