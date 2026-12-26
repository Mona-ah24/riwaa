import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../core/widgets/link_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 60,
        leading: Padding(
          padding: const EdgeInsetsDirectional.only(start: 16),
          child: SvgPicture.asset(
            'assets/branding/riwaa-4-leaf-2b22878c.svg',
            semanticsLabel: 'شعار رِواء',
          ),
        ),
        title: const Text('رِواء'),
        actions: [
          IconButton(
            tooltip: 'الإعدادات',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          LinkCard(
            icon: Icons.schedule_outlined,
            title: 'الصلاة القادمة',
            subtitle: 'لا توجد مواقيت بعد',
          ),
          SizedBox(height: 12),
          LinkCard(
              icon: Icons.menu_book_outlined, title: 'المصحف', path: '/quran'),
          SizedBox(height: 12),
          LinkCard(
              icon: Icons.auto_awesome_outlined,
              title: 'الأذكار والأدعية',
              path: '/adhkar'),
          SizedBox(height: 12),
          LinkCard(
              icon: Icons.blur_circular_outlined,
              title: 'السبحة',
              path: '/tasbeeh'),
          SizedBox(height: 12),
          LinkCard(
              icon: Icons.schedule_outlined,
              title: 'مواقيت الصلاة',
              path: '/prayer'),
          SizedBox(height: 12),
          LinkCard(
            icon: Icons.bookmark_outline,
            title: 'متابعة القراءة',
            subtitle: 'لا يوجد موضع محفوظ',
          ),
        ],
      ),
    );
  }
}
