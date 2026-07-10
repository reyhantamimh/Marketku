import 'package:flutter/material.dart';
import '../../styles/cashier_styles.dart';

/// Widget untuk menampilkan empty state
class EmptyStateWidget extends StatelessWidget {
  final bool hasFilteredProducts;
  final bool hasSearchText;
  final bool hasProducts;
  final bool isAdmin;

  const EmptyStateWidget({
    super.key,
    required this.hasFilteredProducts,
    required this.hasSearchText,
    required this.hasProducts,
    required this.isAdmin,
  });

  @override
  Widget build(BuildContext context) {
    if (!hasFilteredProducts && hasSearchText) {
      return const Center(
        child: Padding(
          padding: CashierStyles.allSidesPadding,
          child: Text(
            'Produk tidak ditemukan',
            style: CashierStyles.emptyProductsStyle,
          ),
        ),
      );
    }

    if (!hasProducts) {
      return Center(
        child: Padding(
          padding: CashierStyles.allSidesPadding,
          child: Column(
            children: [
              const Text(
                'Belum ada produk.',
                style: CashierStyles.emptyProductsStyle,
              ),
              Text(
                isAdmin
                    ? 'Tambahkan produk terlebih dahulu.'
                    : 'Hubungi admin untuk menambahkan produk.',
                style: CashierStyles.emptyProductsSubStyle,
              ),
            ],
          ),
        ),
      );
    }

    return const SizedBox.shrink();
  }
}
