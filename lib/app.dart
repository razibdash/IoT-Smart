import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'services/ads_service.dart';
import 'services/auth_service.dart';
import 'services/device_service.dart';

class SmartRouterApp extends StatelessWidget {
  const SmartRouterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
        ChangeNotifierProvider(create: (_) => DeviceService()),
        ChangeNotifierProvider(create: (_) => AdsService()),
      ],
      child: MaterialApp(
        title: 'Smart Router Control',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        initialRoute: AppRoutes.splash,
        onGenerateRoute: AppRoutes.onGenerateRoute,
        builder: (context, child) => DecoratedBox(
          decoration: const BoxDecoration(gradient: AppTheme.backgroundGradient),
          child: child,
        ),
      ),
    );
  }
}
