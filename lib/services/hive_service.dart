// services/hive_service.dart
import 'package:hive/hive.dart';
import '../models/medicine.dart';

class HiveService {
  static const String boxName = 'medicines';

  Future<Box<Medicine>> openBox() async {
    return await Hive.openBox<Medicine>(boxName);
  }
}
