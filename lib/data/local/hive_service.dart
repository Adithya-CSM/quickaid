import 'package:hive_flutter/hive_flutter.dart';
import '../models/user_profile.dart';
import '../models/medical_note.dart';

class HiveService {
  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(UserProfileAdapter());
    Hive.registerAdapter(MedicalNoteAdapter());
  }
}
