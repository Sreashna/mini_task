import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widget/menu_card.dart';
import '../routes/app_routes.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});
  static const List<Map<String, dynamic>> _menuItems = [
    {
      'icon': Icons.article_rounded,
      'title': 'Posts',
      'color': Colors.blue,
      'route': AppRoutes.posts,
    },
    {
      'icon': Icons.person_rounded,
      'title': 'Profile',
      'color': Colors.deepPurple,
      'route': null,
    },
    {
      'icon': Icons.settings_rounded,
      'title': 'Settings',
      'color': Colors.green,
      'route': null,
    },
    {
      'icon': Icons.info_outline_rounded,
      'title': 'About',
      'color': Colors.orange,
      'route': null,
    },
  ];

  @override
  Widget build(BuildContext context) {
    const userName = 'Sreeku';
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Hello, $userName 👋',
              style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'What would you like to do today?',
              style: textTheme.titleMedium?.copyWith(color: Colors.grey.shade600),
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: _buildMenuGrid(),
          ),
        ],
      ),
    );
  }
  Widget _buildMenuGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.1,
      ),
      itemCount: _menuItems.length,
      itemBuilder: (context, index) {
        final item = _menuItems[index];
        return MenuCard(
          icon: item['icon'] as IconData,
          title: item['title'] as String,
          color: item['color'] as Color,
          onTap: () {
            final route = item['route'] as String?;
            if (route != null) {
              Get.toNamed(route);
            }
          },
        );
      },
    );
  }
}