import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../features/contacts/contact_form_screen.dart';
import '../features/contacts/contacts_controller.dart';
import '../features/contacts/contacts_list_screen.dart';
import '../features/emergency/emergency_confirm_screen.dart';
import '../features/emergency/emergency_controller.dart';
import '../features/history/history_controller.dart';
import '../features/history/history_screen.dart';
import '../features/home/home_controller.dart';
import '../features/home/home_screen.dart';
import '../features/onboarding/onboarding_controller.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/settings/settings_controller.dart';
import '../features/settings/settings_screen.dart';
import '../features/splash/splash_screen.dart';
import '../features/trigger/trigger_controller.dart';
import '../features/trigger/trigger_settings_screen.dart';
import '../features/trigger/trigger_test_screen.dart';
import 'router.dart';
import 'theme.dart';

class SafeAlertApp extends StatelessWidget {
  const SafeAlertApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => OnboardingController()),
        ChangeNotifierProvider(create: (_) => HomeController()),
        ChangeNotifierProvider(create: (_) => ContactsController()),
        ChangeNotifierProvider(create: (_) => TriggerController()),
        ChangeNotifierProvider(create: (_) => EmergencyController()),
        ChangeNotifierProvider(create: (_) => SettingsController()),
        ChangeNotifierProvider(create: (_) => HistoryController()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Safe Alert',
        theme: AppTheme.light(),
        initialRoute: AppRoutes.splash,
        routes: {
          AppRoutes.splash: (_) => const SplashScreen(),
          AppRoutes.onboarding: (_) => const OnboardingScreen(),
          AppRoutes.home: (_) => const HomeScreen(),
          AppRoutes.contacts: (_) => const ContactsListScreen(),
          AppRoutes.contactForm: (_) => const ContactFormScreen(),
          AppRoutes.settings: (_) => const SettingsScreen(),
          AppRoutes.triggerSettings: (_) => const TriggerSettingsScreen(),
          AppRoutes.triggerTest: (_) => const TriggerTestScreen(),
          AppRoutes.emergencyConfirm: (_) => const EmergencyConfirmScreen(),
          AppRoutes.history: (_) => const HistoryScreen(),
        },
      ),
    );
  }
}
