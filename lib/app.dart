import 'package:flutter/material.dart';
import 'package:hoho_skin/core/routes/app_routes.dart';
import 'package:hoho_skin/core/theme/app_theme.dart';

class HohoApp extends StatelessWidget {
  const HohoApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'HOHO SKIN',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        onGenerateRoute: AppRoutes.generate,
        builder: (context, child) =>
            MediaQuery.withClampedTextScaling(maxScaleFactor: 1.2, child: child!),
      );
}
