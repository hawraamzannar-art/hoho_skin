import 'package:flutter/material.dart';
import 'package:hoho_skin/core/constants/app_colors.dart';
import 'package:hoho_skin/core/constants/app_text_styles.dart';
import 'package:hoho_skin/services/favorites_service.dart';
import 'package:hoho_skin/widgets/product_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: FavoritesService.instance,
        builder: (context, _) {
          final items = FavoritesService.instance.items;
          if (items.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Column(mainAxisSize: MainAxisSize.min, spacing: 12, children: [
                  Icon(Icons.favorite_border, size: 56, color: AppColors.sage),
                  Text('Your ritual starts here', style: AppText.title),
                  Text('Tap a heart to keep the products you love.',
                      textAlign: TextAlign.center, style: AppText.body),
                ]),
              ),
            );
          }
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, mainAxisExtent: 270, crossAxisSpacing: 12, mainAxisSpacing: 14),
            itemCount: items.length,
            itemBuilder: (_, i) => ProductCard(
                key: ValueKey(items[i].id), product: items[i], source: 'favorite'),
          );
        },
      );
}
