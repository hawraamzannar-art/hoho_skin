import 'package:flutter/material.dart';
import 'package:hoho_skin/core/constants/app_text_styles.dart';
import 'package:hoho_skin/core/routes/app_routes.dart';
import 'package:hoho_skin/data/mock_products.dart';
import 'package:hoho_skin/widgets/product_card.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(seconds: 3),
          curve: Curves.easeOut,
          builder: (context, t, _) => Column(children: [
            Expanded(
              child: ClipRect(
                child: Transform.scale(scale: 1.12 - 0.12 * t, child: Photo(heroImages[0])),
              ),
            ),
            Opacity(
              opacity: (t * 1.5).clamp(0, 1),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(children: [
                    FittedBox(child: Text('HOHO SKIN', style: AppText.logo.copyWith(fontSize: 34))),
                    const SizedBox(height: 8),
                    const Text('Your Skin, Your Ritual.', style: AppText.body),
                    const SizedBox(height: 20),
                    FilledButton(
                      style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(54)),
                      onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.home),
                      child: const Text('Get Started'),
                    ),
                  ]),
                ),
              ),
            ),
          ]),
        ),
      );
}
