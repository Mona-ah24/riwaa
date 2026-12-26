import 'package:go_router/go_router.dart';

import '../../core/widgets/placeholder_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../home/home_page.dart';
import '../shell/app_shell.dart';

GoRouter createRouter() {
  StatefulShellBranch branch(String path, GoRouterWidgetBuilder builder) =>
      StatefulShellBranch(routes: [GoRoute(path: path, builder: builder)]);

  return GoRouter(
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => AppShell(shell: shell),
        branches: [
          branch('/', (_, _) => const HomePage()),
          branch('/quran', (_, _) => const PlaceholderPage(title: 'المصحف')),
          branch('/adhkar',
              (_, _) => const PlaceholderPage(title: 'الأذكار والأدعية')),
          branch('/tasbeeh', (_, _) => const PlaceholderPage(title: 'السبحة')),
          branch('/prayer',
              (_, _) => const PlaceholderPage(title: 'مواقيت الصلاة')),
        ],
      ),
      GoRoute(path: '/settings', builder: (_, _) => const SettingsPage()),
    ],
  );
}
