import 'package:flutter/material.dart';
import 'package:hoho_skin/core/constants/app_colors.dart';
import 'package:hoho_skin/services/cart_service.dart';

class BottomNavigation extends StatelessWidget {
  const BottomNavigation({super.key, required this.index, required this.onTap});
  final int index;
  final ValueChanged<int> onTap;

  static const _items = [
    ('Home', Icons.home_outlined, Icons.home),
    ('Shop', Icons.storefront_outlined, Icons.storefront),
    ('Favorites', Icons.favorite_border, Icons.favorite),
    ('Cart', Icons.shopping_bag_outlined, Icons.shopping_bag),
    ('Profile', Icons.person_outline, Icons.person),
  ];

  @override
  Widget build(BuildContext context) => Material(
        color: AppColors.cream,
        child: SafeArea(
          top: false,
          child: Row(children: [
            for (final (i, item) in _items.indexed)
              Expanded(
                child: InkWell(
                  onTap: () => onTap(i),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: EdgeInsets.symmetric(horizontal: index == i ? 16 : 8, vertical: 4),
                        decoration: BoxDecoration(
                            color: index == i ? AppColors.deep : Colors.transparent,
                            borderRadius: BorderRadius.circular(20)),
                        child: ListenableBuilder(
                          listenable: CartService.instance,
                          builder: (_, _) => Badge(
                            isLabelVisible: i == 3 && CartService.instance.count > 0,
                            label: Text('${CartService.instance.count}'),
                            child: Icon(index == i ? item.$3 : item.$2,
                                color: index == i ? AppColors.cream : AppColors.olive),
                          ),
                        ),
                      ),
                      Text(item.$1,
                          maxLines: 1,
                          style: const TextStyle(fontSize: 11, color: AppColors.deep)),
                    ]),
                  ),
                ),
              ),
          ]),
        ),
      );
}
