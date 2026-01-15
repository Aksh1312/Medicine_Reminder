// main.dart
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:remind/services/exact_alarm_settings.dart';
import 'models/medicine.dart';
import 'viewmodels/medicine_viewmodel.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  tz.initializeTimeZones();
  await Hive.initFlutter();
  Hive.registerAdapter(MedicineAdapter());
  await openExactAlarmSettings();
  //await Hive.deleteBoxFromDisk('medicines');

  await NotificationService.init();

  runApp(
    ChangeNotifierProvider(
      create: (_) => MedicineViewModel()..loadMedicines(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.theme,
      home: HomeScreen(),
    );
  }
}
