import 'package:flutter/material.dart';
import '../../styles/cashier_styles.dart';

/// Widget untuk header halaman kasir
class CashierHeaderWidget extends StatelessWidget {
  final bool isAdmin;
  final VoidCallback onAddProduct;
  final VoidCallback onManageProducts;

  const CashierHeaderWidget({
    super.key,
    required this.isAdmin,
    required this.onAddProduct,
    required this.onManageProducts,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Left side - Logo and App Title
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Logo with store icon
            Container(
              width: CashierStyles.headerLogoSize,
              height: CashierStyles.headerLogoSize,
              decoration: CashierStyles.headerLogoDecoration,
              child: const Icon(
                CashierStyles.storeIcon,
                color: CashierStyles.whiteIconColor,
                size: CashierStyles.headerLogoIconSize,
              ),
            ),
            CashierStyles.headerLogoSpacing,
            // App Title
            const Text(
              'Marketku',
              style: CashierStyles.appTittleStyleDefault,
            ),
          ],
        ),
        // Right side - Admin buttons
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isAdmin)
              IconButton(
                onPressed: onAddProduct,
                icon: const Icon(CashierStyles.addIcon),
                tooltip: 'Add Product',
              ),
            if (isAdmin)
              IconButton(
                onPressed: onManageProducts,
                icon: const Icon(CashierStyles.manageIcon),
                tooltip: 'Kelola Produk',
              ),
          ],
        ),
      ],
    );
  }
}