import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/schedule_model.dart';
import '../../services/device_service.dart';

const _dayLabels = {1: 'Mon', 2: 'Tue', 3: 'Wed', 4: 'Thu', 5: 'Fri', 6: 'Sat', 7: 'Sun'};

class ScheduleScreen extends StatelessWidget {
  final String deviceId;

  const ScheduleScreen({super.key, required this.deviceId});

  @override
  Widget build(BuildContext context) {
    final schedules = context.watch<DeviceService>().schedulesForDevice(
      deviceId,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Schedule')),
      body: schedules.isEmpty
          ? const Center(child: Text('No schedules yet'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: schedules.length,
              itemBuilder: (context, index) {
                final schedule = schedules[index];
                final days = (schedule.days.toList()..sort())
                    .map((d) => _dayLabels[d])
                    .join(', ');
                return Card(
                  child: ListTile(
                    title: Text('${schedule.onTime} → ${schedule.offTime}'),
                    subtitle: Text(days),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Switch(
                          value: schedule.enabled,
                          onChanged: (_) => context
                              .read<DeviceService>()
                              .toggleSchedule(schedule.id),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => context
                              .read<DeviceService>()
                              .removeSchedule(schedule.id),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddScheduleSheet(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddScheduleSheet(BuildContext context) {
    final deviceService = context.read<DeviceService>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => _AddScheduleSheet(
        deviceId: deviceId,
        onSave: (schedule) => deviceService.addSchedule(schedule),
      ),
    );
  }
}

class _AddScheduleSheet extends StatefulWidget {
  final String deviceId;
  final void Function(ScheduleModel) onSave;

  const _AddScheduleSheet({required this.deviceId, required this.onSave});

  @override
  State<_AddScheduleSheet> createState() => _AddScheduleSheetState();
}

class _AddScheduleSheetState extends State<_AddScheduleSheet> {
  final Set<int> _selectedDays = {1, 2, 3, 4, 5};
  TimeOfDay _onTime = const TimeOfDay(hour: 8, minute: 0);
  TimeOfDay _offTime = const TimeOfDay(hour: 22, minute: 0);

  String _format(TimeOfDay time) =>
      '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'New Schedule',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            children: _dayLabels.entries
                .map(
                  (entry) => FilterChip(
                    label: Text(entry.value),
                    selected: _selectedDays.contains(entry.key),
                    onSelected: (selected) => setState(() {
                      if (selected) {
                        _selectedDays.add(entry.key);
                      } else {
                        _selectedDays.remove(entry.key);
                      }
                    }),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 16),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Turn ON at'),
            trailing: Text(_format(_onTime)),
            onTap: () async {
              final picked = await showTimePicker(
                context: context,
                initialTime: _onTime,
              );
              if (picked != null) setState(() => _onTime = picked);
            },
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Turn OFF at'),
            trailing: Text(_format(_offTime)),
            onTap: () async {
              final picked = await showTimePicker(
                context: context,
                initialTime: _offTime,
              );
              if (picked != null) setState(() => _offTime = picked);
            },
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _selectedDays.isEmpty
                ? null
                : () {
                    widget.onSave(
                      ScheduleModel(
                        id: DateTime.now().microsecondsSinceEpoch.toString(),
                        deviceId: widget.deviceId,
                        days: {..._selectedDays},
                        onTime: _format(_onTime),
                        offTime: _format(_offTime),
                      ),
                    );
                    Navigator.of(context).pop();
                  },
            child: const Text('Save Schedule'),
          ),
        ],
      ),
    );
  }
}
