import 'package:flutter/material.dart';
import '../../styles/cashier_styles.dart';

/// Widget untuk search bar
class SearchBarWidget extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback? onClear;

  const SearchBarWidget({
    super.key,
    required this.controller,
    this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, child) {
        return TextFormField(
          controller: controller,
          decoration: CashierStyles.searchFieldDecoration.copyWith(
            suffixIcon: controller.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(
                      CashierStyles.clearIcon,
                      color: CashierStyles.clearIconColor,
                    ),
                    onPressed: () {
                      controller.clear();
                      onClear?.call();
                    },
                  )
                : null,
          ),
        );
      },
    );
  }
}