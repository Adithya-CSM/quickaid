import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';
import 'data/local/hive_service.dart';
import 'data/repositories/profile_repo.dart';
import 'providers/profile_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait mode
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Set system UI overlay style (dark theme)
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  // Initialize Hive
  await HiveService.init();

  // Initialize profile repository (open box)
  final profileRepo = ProfileRepository();
  await profileRepo.init();

  runApp(
    ProviderScope(
      overrides: [
        profileRepositoryProvider.overrideWithValue(profileRepo),
      ],
      child: const QuickAidApp(),
    ),
  );
}
