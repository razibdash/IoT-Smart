import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/device_model.dart';
import '../../services/device_service.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/primary_button.dart';

class SharingScreen extends StatelessWidget {
  final String deviceId;

  const SharingScreen({super.key, required this.deviceId});

  @override
  Widget build(BuildContext context) {
    final device = context.watch<DeviceService>().deviceById(deviceId);
    final sharedUsers = device?.sharedWith ?? [];

    return Scaffold(
      appBar: AppBar(title: const Text('Sharing')),
      body: sharedUsers.isEmpty
          ? const Center(child: Text('Not shared with anyone yet'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: sharedUsers.length,
              itemBuilder: (context, index) {
                final user = sharedUsers[index];
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text(user.name[0].toUpperCase())),
                    title: Text(user.name),
                    subtitle: Text('${user.email} · ${user.role}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.person_remove_outlined),
                      onPressed: () => context.read<DeviceService>().revokeShare(
                        deviceId,
                        user.id,
                      ),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showInviteDialog(context),
        icon: const Icon(Icons.person_add_alt),
        label: const Text('Invite'),
      ),
    );
  }

  void _showInviteDialog(BuildContext context) {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    String role = 'Member';
    final deviceService = context.read<DeviceService>();

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setState) => AlertDialog(
          title: const Text('Invite Someone'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppTextField(label: 'Name', controller: nameController),
              const SizedBox(height: 12),
              AppTextField(
                label: 'Email',
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: role,
                decoration: const InputDecoration(labelText: 'Role'),
                items: const [
                  DropdownMenuItem(value: 'Member', child: Text('Member')),
                  DropdownMenuItem(value: 'Admin', child: Text('Admin')),
                ],
                onChanged: (value) => setState(() => role = value ?? role),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            PrimaryButton(
              label: 'Send Invite',
              onPressed: () {
                if (nameController.text.trim().isEmpty ||
                    emailController.text.trim().isEmpty) {
                  return;
                }
                deviceService.shareDevice(
                  deviceId,
                  SharedUser(
                    id: DateTime.now().microsecondsSinceEpoch.toString(),
                    name: nameController.text.trim(),
                    email: emailController.text.trim(),
                    role: role,
                  ),
                );
                Navigator.of(dialogContext).pop();
              },
            ),
          ],
        ),
      ),
    );
  }
}
