import 'package:flutter/material.dart';
import 'package:hoho_skin/models/product_model.dart';
import 'package:hoho_skin/screens/home/home_screen.dart';
import 'package:hoho_skin/screens/product_details/product_details_screen.dart';
import 'package:hoho_skin/screens/splash/splash_screen.dart';

abstract final class AppRoutes {
  static const splash = '/';
  static const home = '/home';
  static const details = '/details';

  static Route<void> generate(RouteSettings settings) {
    final Widget page = switch (settings.name) {
      home => const MainShell(),
      details => ProductDetailsScreen(
          args: settings.arguments! as ({Product product, String heroTag})),
      _ => const SplashScreen(),
    };
    return PageRouteBuilder<void>(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 450),
      pageBuilder: (_, _, _) => page,
      transitionsBuilder: (_, animation, _, child) =>
          FadeTransition(opacity: animation, child: child),
    );
  }
}
