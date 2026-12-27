import 'package:flutter/material.dart';
import 'package:hoho_skin/core/constants/app_colors.dart';
import 'package:hoho_skin/core/constants/app_text_styles.dart';
import 'package:hoho_skin/core/routes/app_routes.dart';
import 'package:hoho_skin/models/product_model.dart';
import 'package:hoho_skin/services/cart_service.dart';
import 'package:hoho_skin/services/favorites_service.dart';

class Photo extends StatelessWidget {
  const Photo(this.url, {super.key});
  final String url;

  @override
  Widget build(BuildContext context) => Image.network(
        url,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (_, _, _) => const ColoredBox(
            color: AppColors.beige,
            child: Center(child: Icon(Icons.spa_outlined, color: AppColors.olive))),
      );
}

class FavoriteButton extends StatelessWidget {
  const FavoriteButton(this.product, {super.key});
  final Product product;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: FavoritesService.instance,
        builder: (_, _) {
          final liked = FavoritesService.instance.contains(product);
          return IconButton.filled(
            tooltip: liked ? 'Remove from favorites' : 'Add to favorites',
            style: IconButton.styleFrom(backgroundColor: AppColors.cream),
            onPressed: () => FavoritesService.instance.toggle(product),
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
              child: Icon(liked ? Icons.favorite : Icons.favorite_border,
                  key: ValueKey(liked), color: AppColors.deep, size: 20),
            ),
          );
        },
      );
}

class AddButton extends StatefulWidget {
  const AddButton(this.product, {super.key});
  final Product product;

  @override
  State<AddButton> createState() => _AddButtonState();
}

class _AddButtonState extends State<AddButton> {
  bool _added = false;

  Future<void> _add() async {
    CartService.instance.add(widget.product);
    setState(() => _added = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (mounted) {
      setState(() => _added = false);
    }
  }

  @override
  Widget build(BuildContext context) => IconButton.filled(
        tooltip: 'Add to Cart',
        style: IconButton.styleFrom(backgroundColor: AppColors.deep),
        onPressed: _add,
        icon: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
          child: Icon(_added ? Icons.check : Icons.add_shopping_cart,
              key: ValueKey(_added), color: AppColors.cream, size: 18),
        ),
      );
}

class ProductCard extends StatefulWidget {
  const ProductCard({super.key, required this.product, required this.source});
  final Product product;
  final String source;

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final tag = '${widget.source}-${p.id}';
    return AnimatedScale(
      scale: _down ? 0.97 : 1,
      duration: const Duration(milliseconds: 120),
      child: Material(
        color: AppColors.cream,
        elevation: 3,
        shadowColor: AppColors.deep.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(22),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onHighlightChanged: (v) => setState(() => _down = v),
          onTap: () => Navigator.pushNamed(context, AppRoutes.details,
              arguments: (product: p, heroTag: tag)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              child: Stack(fit: StackFit.expand, children: [
                Hero(tag: tag, child: Photo(p.image)),
                Positioned(top: 2, right: 2, child: FavoriteButton(p)),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 6, 4),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(p.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.title.copyWith(fontSize: 14)),
                Text('★ ${p.rating}', style: AppText.body.copyWith(fontSize: 12)),
                Row(children: [
                  Expanded(child: Text('\$${p.price.toStringAsFixed(2)}', style: AppText.price)),
                  AddButton(p),
                ]),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}
