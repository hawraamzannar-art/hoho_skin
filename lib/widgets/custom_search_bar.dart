import 'package:flutter/material.dart';
import 'package:hoho_skin/core/constants/app_colors.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key, required this.onChanged});
  final ValueChanged<String> onChanged;

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(30), borderSide: BorderSide(color: color));

  @override
  Widget build(BuildContext context) => TextField(
        onChanged: onChanged,
        onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: 'Search products',
          prefixIcon: const Icon(Icons.search, color: AppColors.olive),
          filled: true,
          fillColor: AppColors.cream,
          enabledBorder: _border(AppColors.beige),
          focusedBorder: _border(AppColors.deep),
        ),
      );
}
