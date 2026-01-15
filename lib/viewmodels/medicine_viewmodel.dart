// viewmodels/medicine_viewmodel.dart
import 'package:flutter/material.dart';
import '../models/medicine.dart';
import '../services/hive_service.dart';
import '../services/notification_service.dart';


class MedicineViewModel extends ChangeNotifier {
  final HiveService _hiveService = HiveService();
  List<Medicine> medicines = [];


  Future<void> loadMedicines() async {
    final box = await _hiveService.openBox();
    medicines = box.values.toList()
      ..sort((a, b) => a.time.compareTo(b.time));


    notifyListeners(); // 🔑 REQUIRED
  }


  Future<void> addMedicine(Medicine medicine) async {
    final box = await _hiveService.openBox();


    // 1️⃣ Save immediately
    final key = await box.add(medicine);


    // 2️⃣ Update UI immediately
    medicines.add(medicine);
    medicines.sort((a, b) => a.time.compareTo(b.time));
    notifyListeners(); // 🔑 THIS fixes “real-time” issue


    // 3️⃣ Schedule notification (can be async)
    try {
      await NotificationService.scheduleNotification(
        id: key,
        title: 'Medicine Reminder',
        body: '${medicine.name} - ${medicine.dose}',
        scheduledTime: medicine.time,
      );
    } catch (e) {
      debugPrint('Notification error: $e');
    }
  }
}





