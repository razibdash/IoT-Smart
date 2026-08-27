import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../services/ads_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _deviceOfflineAlerts = true;

  @override
  Widget build(BuildContext context) {
    final adsService = context.watch<AdsService>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Push Notifications'),
            subtitle: const Text('Get notified about device status changes'),
            value: _pushNotifications,
            onChanged: (value) => setState(() => _pushNotifications = value),
          ),
          SwitchListTile(
            title: const Text('Device Offline Alerts'),
            subtitle: const Text('Alert me when a device goes offline'),
            value: _deviceOfflineAlerts,
            onChanged: (value) =>
                setState(() => _deviceOfflineAlerts = value),
          ),
          SwitchListTile(
            title: const Text('Show Ads'),
            subtitle: const Text('Display ad banners in the app'),
            value: adsService.showAds,
            onChanged: (value) =>
                context.read<AdsService>().setShowAds(value),
          ),
          const ListTile(title: Text('App Version'), trailing: Text('1.0.0')),
        ],
      ),
    );
  }
}
