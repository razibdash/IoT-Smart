import 'package:flutter/material.dart';

import '../../screens/ads/interstitial_ad_screen.dart';
import '../../screens/auth/login_screen.dart';
import '../../screens/auth/register_screen.dart';
import '../../screens/device/add_device_screen.dart';
import '../../screens/device/ble_pairing_screen.dart';
import '../../screens/device/device_details_screen.dart';
import '../../screens/device/schedule_screen.dart';
import '../../screens/device/sharing_screen.dart';
import '../../screens/device/timer_screen.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/profile/profile_screen.dart';
import '../../screens/settings/settings_screen.dart';
import '../../screens/splash/splash_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const splash = '/';
  static const interstitialAd = '/ad-interstitial';
  static const login = '/login';
  static const register = '/register';
  static const home = '/home';
  static const addDevice = '/add-device';
  static const blePairing = '/ble-pairing';
  static const deviceDetails = '/device-details';
  static const timer = '/timer';
  static const schedule = '/schedule';
  static const sharing = '/sharing';
  static const profile = '/profile';
  static const settings = '/settings';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case interstitialAd:
        return MaterialPageRoute(
          builder: (_) =>
              InterstitialAdScreen(nextRoute: settings.arguments as String),
        );
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case addDevice:
        return MaterialPageRoute(builder: (_) => const AddDeviceScreen());
      case blePairing:
        return MaterialPageRoute(builder: (_) => const BlePairingScreen());
      case deviceDetails:
        return MaterialPageRoute(
          builder: (_) => DeviceDetailsScreen(
            deviceId: settings.arguments as String,
          ),
        );
      case timer:
        return MaterialPageRoute(
          builder: (_) => TimerScreen(deviceId: settings.arguments as String),
        );
      case schedule:
        return MaterialPageRoute(
          builder: (_) =>
              ScheduleScreen(deviceId: settings.arguments as String),
        );
      case sharing:
        return MaterialPageRoute(
          builder: (_) =>
              SharingScreen(deviceId: settings.arguments as String),
        );
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case AppRoutes.settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
