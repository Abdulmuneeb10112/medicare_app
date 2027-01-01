import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_colors.dart';
import '../core/providers/theme_provider.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/screens/registration_screen.dart';
import '../features/auth/presentation/screens/splash_screen.dart';
import '../features/calendar/presentation/screens/calendar_screen.dart';
import '../features/medicine/presentation/providers/medicine_provider.dart';
import '../features/medicine/presentation/screens/add_medicine.dart';
import '../features/medicine/presentation/screens/daily_schedule.dart';
import '../features/medicine/presentation/screens/home_dashboard.dart';
import '../features/medicine/presentation/screens/medicine_details.dart';
import '../features/medicine/presentation/screens/medicine_history.dart';
import '../features/medicine/presentation/screens/medicine_list.dart';
import '../features/notifications/presentation/screens/notifications_refill_reminders.dart';
import '../features/profile/presentation/screens/profile_settings.dart';
import 'injection_container.dart';

class MediCareApp extends StatelessWidget {
  const MediCareApp({super.key});

  @override
  Widget build(BuildContext context) => MultiProvider(
    providers: [
      ChangeNotifierProvider<ThemeProvider>.value(value: di<ThemeProvider>()),
      ChangeNotifierProvider<MedicineProvider>(
        create: (_) => di<MedicineProvider>(),
      ),
    ],
    child: Consumer<ThemeProvider>(
      builder: (context, themeProvider, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'MediCare',
        theme: _lightTheme,
        darkTheme: _darkTheme,
        themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
        home: const SplashScreen(),
        routes: {
          '/login': (_) => const LoginScreen(),
          '/register': (_) => const RegistrationScreen(),
          '/home': (_) => const HomeDashboard(),
          '/details': (_) => const MedicineDetails(),
          '/schedule': (_) => const DailySchedule(),
          '/medicines': (_) => const MedicineList(),
          '/add-medicine': (_) => const AddMedicine(),
          '/history': (_) => const MedicineHistory(),
          '/profile': (_) => const ProfileSettings(),
          '/calendar': (_) => const CalendarScreen(),
          '/notifications': (_) => const NotificationsRefillReminders(),
        },
      ),
    ),
  );
}

final _lightTheme = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: AppColors.pageBackground,
  colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.pageBackground,
    foregroundColor: AppColors.navy,
    elevation: 0,
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(13),
      borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(13),
      borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(13),
      borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
    ),
  ),
);

final _darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  scaffoldBackgroundColor: const Color(0xFF121722),
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    brightness: Brightness.dark,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF121722),
    foregroundColor: Colors.white,
    elevation: 0,
  ),
);
