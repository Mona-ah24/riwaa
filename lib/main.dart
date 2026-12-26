import 'package:flutter/material.dart';

import 'app/app.dart';
import 'core/database/app_database.dart';
import 'features/settings/data/repositories/drift_settings_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final repository = DriftSettingsRepository(AppDatabase());
  final initial = await repository.load();
  runApp(RiwaaApp(repository: repository, initial: initial));
}
