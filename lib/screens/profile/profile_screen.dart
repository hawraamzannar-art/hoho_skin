import 'package:flutter/material.dart';
import 'package:hoho_skin/core/constants/app_colors.dart';
import 'package:hoho_skin/core/constants/app_text_styles.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.onNavigate});
  final void Function(int) onNavigate;

  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
        const CircleAvatar(
            radius: 42,
            backgroundColor: AppColors.beige,
            child: Icon(Icons.person_outline, size: 40, color: AppColors.deep)),
        const SizedBox(height: 12),
        const Text('Hello, Beautiful.', textAlign: TextAlign.center, style: AppText.title),
        const SizedBox(height: 20),
        for (final (label, icon, tab) in [
          ('My favorites', Icons.favorite_border, 2),
          ('My cart', Icons.shopping_bag_outlined, 3),
          ('Browse the shop', Icons.storefront_outlined, 1),
        ])
          ListTile(
              leading: Icon(icon, color: AppColors.deep),
              title: Text(label),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => onNavigate(tab)),
      ]);
}
