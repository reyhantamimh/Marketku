import 'package:flutter/material.dart';
import '../../styles/manage_products_styles.dart';

class SearchBarWidget extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onClear;

  const SearchBarWidget({
    super.key,
    required this.controller,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: ManageProductsStyles.defaultPadding,
      child: TextField(
        controller: controller,
        decoration: ManageProductsStyles.searchFieldDecoration().copyWith(
          suffixIcon: controller.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: onClear,
                )
              : null,
        ),
      ),
    );
  }
}