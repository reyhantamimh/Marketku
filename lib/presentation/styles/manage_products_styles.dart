import 'package:flutter/material.dart';

class ManageProductsStyles {
  // Colors
  static const Color primaryColor = Colors.blue;
  static const Color successColor = Colors.green;
  static const Color errorColor = Colors.red;
  static const Color selectedBackgroundColor = Color(0xFFE3F2FD);
  static const Color unselectedBackgroundColor = Color(0xFFF5F5F5);
  static const Color selectionInfoBackgroundColor = Color(0xFFE3F2FD);
  static const Color priceColor = Colors.black;
  static const Color stockInColor = Colors.black;
  static const Color stockOutColor = Color(0xFFD32F2F);
  static const Color infoColor = Color(0xFF1976D2);
  static const Color borderColor = Color(0xFFE0E0E0);
  static const Color imageBackgroundColor = Color(0xFFE0E0E0);
  static const Color emptyStateColor = Color(0xFFBDBDBD);
  static const Color emptyStateTextColor = Color(0xFF757575);
  
  

  // Sizes
  static const double productImageSize = 80;
  static const double emptyStateIconSize = 80;
  static const double borderRadius = 12;

  // Padding
  static const EdgeInsets defaultPadding = EdgeInsets.all(16);
  static const EdgeInsets itemPadding = EdgeInsets.all(12);
  static const EdgeInsets itemMargin = EdgeInsets.only(bottom: 12);
  static const EdgeInsets selectionInfoPadding = EdgeInsets.symmetric(horizontal: 16, vertical: 8);
  static const EdgeInsets checkboxPadding = EdgeInsets.only(right: 12);

  // Duration
  static const Duration snackBarDuration = Duration(seconds: 3);

  // Text Styles
  static TextStyle stockTextStyle(int stock) {
    return TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: stock > 0 ? stockInColor : stockOutColor,
    );
  }

  static const TextStyle productNameStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle originalPriceStyle = TextStyle(
    fontSize: 12,
    decoration: TextDecoration.lineThrough,
    color: Colors.grey,
  );

  static const TextStyle discountedPriceStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: Colors.green,
  );

  static const TextStyle regularPriceStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: priceColor,
  );

  static const TextStyle discountLabelStyle = TextStyle(
    color: Colors.white,
    fontSize: 10,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle emptyStateStyle = TextStyle(
    fontSize: 18,
    color: emptyStateTextColor,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle selectionInfoStyle = TextStyle(
    color: infoColor,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle floatingButtonStyle = TextStyle(
    color: Colors.white,
  );

  // Decorations
  static BoxDecoration productItemDecoration({required bool isSelected}) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(borderRadius),
      color: isSelected ? selectedBackgroundColor : unselectedBackgroundColor,
      border: isSelected
          ? Border.all(color: primaryColor, width: 2)
          : Border.all(color: borderColor, width: 1),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }

  static BoxDecoration productImageDecoration() {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      color: imageBackgroundColor,
    );
  }

  static BoxDecoration discountBadgeDecoration() {
    return BoxDecoration(
      color: Colors.red,
      borderRadius: BorderRadius.circular(4),
    );
  }

  // Input Decorations
  static InputDecoration searchFieldDecoration() {
    return InputDecoration(
      hintText: 'Cari produk...',
      prefixIcon: const Icon(Icons.search),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: const BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        borderSide: const BorderSide(color: primaryColor),
      ),
    );
  }

  static const InputDecoration nameFieldDecoration = InputDecoration(
    labelText: 'Nama Produk',
    border: OutlineInputBorder(),
  );

  static const InputDecoration priceFieldDecoration = InputDecoration(
    labelText: 'Harga',
    border: OutlineInputBorder(),
    prefixText: 'Rp ',
  );

  static const InputDecoration stockFieldDecoration = InputDecoration(
    labelText: 'Stok',
    border: OutlineInputBorder(),
  );

  static const InputDecoration discountFieldDecoration = InputDecoration(
    labelText: 'Diskon (%)',
    border: OutlineInputBorder(),
    suffixText: '%',
    helperText: 'Masukkan angka 0-100',
  );

  // Button Styles
  static ButtonStyle deleteButtonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: errorColor,
      foregroundColor: Colors.white,
    );
  }
  
}