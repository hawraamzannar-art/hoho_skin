import 'package:flutter/material.dart';
import 'package:hoho_skin/core/constants/app_colors.dart';
import 'package:hoho_skin/core/constants/app_text_styles.dart';
import 'package:hoho_skin/services/cart_service.dart';
import 'package:hoho_skin/widgets/product_card.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key, required this.onShop});
  final VoidCallback onShop;

  Widget _line(String label, double value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(label, style: AppText.body),
          Text('\$${value.toStringAsFixed(2)}', style: AppText.price),
        ]),
      );

  void _checkout(BuildContext context) {
    final total = CartService.instance.total.toStringAsFixed(2);
    final messenger = ScaffoldMessenger.of(context);
    showDialog<void>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('Place demo order?'),
        content: Text('Total \$$total. No payment is taken.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              Navigator.pop(dialog);
              CartService.instance.clear();
              messenger.showSnackBar(const SnackBar(content: Text('Order placed. Thank you.')));
            },
            child: const Text('Place order'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = CartService.instance;
    return ListenableBuilder(
      listenable: cart,
      builder: (context, _) {
        if (cart.items.isEmpty) {
          return Center(
            child: Column(mainAxisSize: MainAxisSize.min, spacing: 16, children: [
              const Text('Your cart is empty', style: AppText.title),
              FilledButton(onPressed: onShop, child: const Text('Shop Now')),
            ]),
          );
        }
        return ListView(padding: const EdgeInsets.all(20), children: [
          const Text('Your Cart', style: AppText.display),
          for (final MapEntry(key: p, value: q) in cart.items.entries)
            Padding(
              padding: const EdgeInsets.only(top: 14),
              child: Row(children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: SizedBox.square(dimension: 84, child: Photo(p.image)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(p.name, maxLines: 2, style: AppText.price),
                    Text('\$${p.price.toStringAsFixed(2)}', style: AppText.body),
                    Row(children: [
                      IconButton(
                          tooltip: 'Decrease quantity',
                          onPressed: () => cart.setQuantity(p, q - 1),
                          icon: const Icon(Icons.remove_circle_outline)),
                      Text('$q'),
                      IconButton(
                          tooltip: 'Increase quantity',
                          onPressed: () => cart.setQuantity(p, q + 1),
                          icon: const Icon(Icons.add_circle_outline)),
                    ]),
                  ]),
                ),
                IconButton(
                    tooltip: 'Remove',
                    onPressed: () => cart.setQuantity(p, 0),
                    icon: const Icon(Icons.close)),
              ]),
            ),
          const Divider(height: 40, color: AppColors.beige),
          _line('Subtotal', cart.subtotal),
          _line('Delivery (free from \$100)', cart.delivery),
          _line('Total', cart.total),
          const SizedBox(height: 16),
          FilledButton(onPressed: () => _checkout(context), child: const Text('Checkout')),
        ]);
      },
    );
  }
}
