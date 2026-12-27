import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hoho_skin/core/constants/app_colors.dart';
import 'package:hoho_skin/core/constants/app_text_styles.dart';
import 'package:hoho_skin/data/mock_products.dart';
import 'package:hoho_skin/screens/cart/cart_screen.dart';
import 'package:hoho_skin/screens/favorites/favorites_screen.dart';
import 'package:hoho_skin/screens/profile/profile_screen.dart';
import 'package:hoho_skin/screens/shop/shop_screen.dart';
import 'package:hoho_skin/widgets/bottom_navigation.dart';
import 'package:hoho_skin/widgets/custom_search_bar.dart';
import 'package:hoho_skin/widgets/product_card.dart';
import 'package:hoho_skin/widgets/section_header.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;
  String? _category;

  void _go(int index, [String? category]) => setState(() {
        _index = index;
        _category = category;
      });

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          bottom: false,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: KeyedSubtree(
              key: ValueKey(_index),
              child: switch (_index) {
                1 => ShopScreen(initialCategory: _category),
                2 => const FavoritesScreen(),
                3 => CartScreen(onShop: () => _go(1)),
                4 => ProfileScreen(onNavigate: _go),
                _ => HomeScreen(onNavigate: _go),
              },
            ),
          ),
        ),
        bottomNavigationBar: BottomNavigation(index: _index, onTap: _go),
      );
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.onNavigate});
  final void Function(int, [String?]) onNavigate;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final Timer _timer;
  int _slide = 0;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 5),
        (_) => setState(() => _slide = (_slide + 1) % heroImages.length));
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shown = products
        .where((p) => _query.isEmpty
            ? p.rating >= 4.8
            : p.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();
    return ListView(padding: const EdgeInsets.only(bottom: 24), children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 8, 12),
        child: Row(children: [
          const Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('HOHO SKIN', style: AppText.logo),
              Text('Hello, Beautiful.', style: AppText.body),
            ]),
          ),
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => ScaffoldMessenger.of(context)
                .showSnackBar(const SnackBar(content: Text('You’re all caught up.'))),
            icon: const Icon(Icons.notifications_none),
          ),
          IconButton(
            tooltip: 'Profile',
            onPressed: () => widget.onNavigate(4),
            icon: const Icon(Icons.person_outline),
          ),
        ]),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: CustomSearchBar(
            key: const ValueKey('search'),
            onChanged: (v) => setState(() => _query = v.trim())),
      ),
      // Offstage keeps the search field in place while results show.
      Offstage(
        offstage: _query.isNotEmpty,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            height: 360,
            margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(28)),
            child: Stack(fit: StackFit.expand, children: [
              AnimatedSwitcher(
                duration: const Duration(seconds: 1),
                child: SizedBox.expand(key: ValueKey(_slide), child: Photo(heroImages[_slide])),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                      begin: Alignment.center,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, AppColors.deep.withValues(alpha: 0.92)]),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Discover Your Natural Glow.',
                          style: AppText.display.copyWith(color: AppColors.cream)),
                      const SizedBox(height: 6),
                      Text('Thoughtfully created skincare for your everyday ritual.',
                          style: AppText.body.copyWith(color: AppColors.cream)),
                      const SizedBox(height: 12),
                      FilledButton.tonal(
                          onPressed: () => widget.onNavigate(1), child: const Text('Shop Now')),
                    ]),
              ),
            ]),
          ),
          const SectionHeader('Categories'),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(spacing: 8, children: [
              for (final c in categories)
                ActionChip(label: Text(c), onPressed: () => widget.onNavigate(1, c)),
            ]),
          ),
        ]),
      ),
      SectionHeader(_query.isEmpty ? 'Featured Products' : 'Search results',
          onViewAll: () => widget.onNavigate(1)),
      if (shown.isEmpty)
        const Center(child: Text('No products match that name.', style: AppText.body))
      else
        SizedBox(
          height: 280,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
            itemCount: shown.length,
            separatorBuilder: (_, _) => const SizedBox(width: 14),
            itemBuilder: (_, i) => SizedBox(
                width: 180,
                child: ProductCard(
                    key: ValueKey(shown[i].id), product: shown[i], source: 'home')),
          ),
        ),
      Container(
        margin: const EdgeInsets.fromLTRB(20, 24, 20, 0),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
            color: AppColors.sage.withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(28)),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Nature Meets Science', style: AppText.title),
          SizedBox(height: 8),
          Text('Botanical ingredients paired with familiar actives like niacinamide and ceramides.',
              style: TextStyle(height: 1.5, color: AppColors.deep)),
        ]),
      ),
    ]);
  }
}
