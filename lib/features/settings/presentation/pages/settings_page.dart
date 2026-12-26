import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/app_settings.dart';
import '../cubit/settings_cubit.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsCubit>().state;
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('مظهر التطبيق'),
          const SizedBox(height: 8),
          SegmentedButton<AppThemePreference>(
            segments: const [
              ButtonSegment(
                  value: AppThemePreference.light, label: Text('فاتح')),
              ButtonSegment(value: AppThemePreference.dark, label: Text('داكن')),
              ButtonSegment(
                  value: AppThemePreference.system, label: Text('حسب النظام')),
            ],
            selected: {settings.theme},
            onSelectionChanged: (value) =>
                context.read<SettingsCubit>().setTheme(value.first),
          ),
          const SizedBox(height: 16),
          Card(
            child: SwitchListTile(
              title: const Text('تذكيرات الصلاة'),
              subtitle: const Text('متوقفة، وتُفعَّل في مرحلة الإشعارات'),
              value: settings.prayerReminders,
              onChanged: null,
            ),
          ),
        ],
      ),
    );
  }
}
