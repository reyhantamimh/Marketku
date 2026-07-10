import 'package:flutter/material.dart';
import '../../styles/manage_products_styles.dart';

class EmptyStateWidget extends StatelessWidget {
  final bool isSearching;

  const EmptyStateWidget({
    super.key,
    required this.isSearching,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSearching ? Icons.search_off : Icons.inventory_2_outlined,
              size: ManageProductsStyles.emptyStateIconSize,
              color: ManageProductsStyles.emptyStateColor,
            ),
            const SizedBox(height: 16),
            Text(
              isSearching 
                ? 'Tidak ada produk yang ditemukan'
                : 'Belum ada produk',
              style: ManageProductsStyles.emptyStateStyle,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              isSearching
                ? 'Coba gunakan kata kunci lain'
                : 'Tambahkan produk pertama Anda',
              style: const TextStyle(
                color: ManageProductsStyles.emptyStateTextColor,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}