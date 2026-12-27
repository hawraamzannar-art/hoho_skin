import 'package:flutter/material.dart';
import 'package:hoho_skin/core/constants/app_text_styles.dart';
import 'package:hoho_skin/models/product_model.dart';
import 'package:hoho_skin/services/cart_service.dart';
import 'package:hoho_skin/widgets/product_card.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required this.args});
  final ({Product product, String heroTag}) args;

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int _quantity = 1;

  Widget _info(String title, String text) => Padding(
        padding: const EdgeInsets.only(top: 20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: AppText.title),
          Text(text, style: AppText.body),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    final p = widget.args.product;
    return Scaffold(
      appBar: AppBar(
          title: const Text('HOHO SKIN', style: AppText.logo),
          actions: [FavoriteButton(p)]),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        SizedBox(
          height: (MediaQuery.sizeOf(context).height * 0.42).clamp(220, 420),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Hero(tag: widget.args.heroTag, child: Photo(p.image)),
          ),
        ),
        const SizedBox(height: 20),
        Text(p.name, style: AppText.display),
        Text('★ ${p.rating}    \$${p.price.toStringAsFixed(2)}', style: AppText.price),
        _info('Description', p.description),
        _info('Ingredients', p.ingredients),
        _info('Benefits', p.benefits),
      ]),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 20, 12),
          child: Row(children: [
            IconButton(
                tooltip: 'Decrease quantity',
                onPressed: _quantity > 1 ? () => setState(() => _quantity--) : null,
                icon: const Icon(Icons.remove)),
            Text('$_quantity', style: AppText.title),
            IconButton(
                tooltip: 'Increase quantity',
                onPressed: () => setState(() => _quantity++),
                icon: const Icon(Icons.add)),
            const SizedBox(width: 8),
            Expanded(
              child: FilledButton(
                onPressed: () {
                  CartService.instance.add(p, _quantity);
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(SnackBar(content: Text('Added $_quantity to your cart')));
                },
                child: const Text('Add to Cart'),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
