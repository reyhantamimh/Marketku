import 'package:flutter/material.dart';

/// Kelas yang berisi semua styling untuk halaman kasir
class CashierStyles {
  // === COLORS ===
  static const Color primaryColor = Colors.black;
  static final Color? backgroundColor = Colors.grey[300];
  static final Color? searchBorderColor = Colors.grey[200];
  static final Color? quantityBackgroundColor = Colors.grey[50];
  static final Color? redAccentColor = Colors.red[50];
  static final Color? greenAccentColor = Colors.green[50];
  static final Color? redIconColor = Colors.red[600];
  static final Color? greenIconColor = Colors.green[600];
  static final Color? greyIconColor = Colors.grey[400];
  static final Color? greyBackgroundColor = Colors.grey[100];
  static Color stockBlackColor = Colors.black;
  static final Color? stockRedColor = Colors.red[600];

  // Specific colors
  static const Color warningIconColor = Colors.orange;
  static const Color clearIconColor = Colors.grey;
  static const Color whiteIconColor = Colors.white;
  static const Color transparentColor = Colors.transparent;
  static const Color snackBarErrorColor = Colors.red;
  static const Color snackBarWarningColor = Colors.orange;

  // Dialog colors
  static const Color dialogPrimaryColor = Color.fromARGB(255, 0, 0, 0);
  static const Color dialogBackgroundColor = Colors.white;
  static const Color dialogFooterColor = Color(0xFFF5F5F5); // Colors.grey[50]
  static final Color? dialogIconBackgroundColor = Colors.grey[100];
  static final Color? dialogIconColor = Colors.grey[600];
  static final Color? dialogLabelColor = Colors.grey[600];
  static const Color dialogValueColor = Colors.black87;
  static final Color? dialogStockInColor = Colors.green[700];
  static final Color? dialogStockOutColor = Colors.red[700];
  static const Color dialogDiscountColor = Colors.red;
  static final Color? dialogDiscountBackgroundColor = Colors.red[50];
  static final Color? dialogDiscountBorderColor = Colors.red[200];
  static final Color? dialogDiscountTextColor = Colors.red[700];

  // === TEXT STYLES ===
  static const TextStyle appTittleStyleDefault = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: primaryColor,
  );

  static TextStyle searchHintStyle = TextStyle(
    color: Colors.grey[400],
  );

  static const TextStyle productNameStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle productPriceStyle = TextStyle(
    fontSize: 16,
    color: Colors.black,
  );

  static TextStyle stockInStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w300,
    color: stockBlackColor,
  );

  static TextStyle stockOutStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w300,
    color: stockRedColor,
  );

  static const TextStyle quantityStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Colors.black87,
  );

  static const TextStyle emptyProductsStyle = TextStyle(
    fontSize: 16,
    color: Colors.grey,
  );

  static const TextStyle emptyProductsSubStyle = TextStyle(
    fontSize: 14,
    color: Colors.grey,
  );

  static const TextStyle checkoutButtonStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: Colors.white,
  );

  static const TextStyle dialogBodyStyle = TextStyle(
    fontSize: 16,
  );

  static const TextStyle warningTitleStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  // Discount styles
  static TextStyle originalPriceStyle = const TextStyle(
    decoration: TextDecoration.lineThrough,
    color: Colors.grey,
    fontSize: 12,
  );

  static const TextStyle discountedPriceStyle = TextStyle(
    color: Colors.green,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle discountBadgeStyle = TextStyle(
    color: Colors.white,
    fontSize: 8,
    fontWeight: FontWeight.bold,
  );

  // Dialog text styles
  static const TextStyle dialogTitleStyle = TextStyle(
    color: Colors.white,
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle dialogProductNameStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.black87,
  );

  static TextStyle dialogStockInStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: dialogStockInColor,
  );

  static TextStyle dialogStockOutStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: dialogStockOutColor,
  );

  static const TextStyle dialogOriginalPriceStyle = TextStyle(
    fontSize: 14,
    decoration: TextDecoration.lineThrough,
    color: Colors.grey,
  );

  static const TextStyle dialogDiscountedPriceStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.red,
  );

  static const TextStyle dialogRegularPriceStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: dialogPrimaryColor,
  );

  static const TextStyle dialogCartQuantityStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: dialogPrimaryColor,
  );

  static TextStyle dialogLabelStyle = TextStyle(
    fontSize: 12,
    color: dialogLabelColor,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle dialogValueStyle = TextStyle(
    fontSize: 14,
    color: dialogValueColor,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle dialogCreatedDateStyle = TextStyle(
    fontSize: 14,
    color: Colors.grey,
  );

  static TextStyle dialogSavingsStyle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: dialogDiscountTextColor,
  );

  static const TextStyle dialogButtonStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  // === DECORATIONS ===
  static BoxDecoration productContainerDecoration = BoxDecoration(
    borderRadius: BorderRadius.circular(8.0),
    color: backgroundColor,
  );

  static BoxDecoration productImageDecoration = BoxDecoration(
    borderRadius: const BorderRadius.only(
      topLeft: Radius.circular(8.0),
      bottomLeft: Radius.circular(8.0),
    ),
    color: Colors.grey[400],
  );

  static BoxDecoration quantityControlsDecoration = BoxDecoration(
    borderRadius: BorderRadius.circular(25),
    color: quantityBackgroundColor,
    border: Border.all(color: searchBorderColor!),
  );

  static BoxDecoration quantityButtonDecoration(bool isActive, bool isAdd) {
    return BoxDecoration(
      shape: BoxShape.circle,
      color: isActive
          ? (isAdd ? greenAccentColor : redAccentColor)
          : greyBackgroundColor,
    );
  }

  static BoxDecoration checkoutButtonDecoration(bool isActive) {
    return BoxDecoration(
      color: isActive ? primaryColor : Colors.grey,
      borderRadius: const BorderRadius.all(Radius.circular(20)),
      boxShadow: isActive
          ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              )
            ]
          : null,
    );
  }

  static BoxDecoration headerLogoDecoration = BoxDecoration(
    color: primaryColor,
    borderRadius: BorderRadius.circular(12.0),
  );

  static BoxDecoration discountBadgeDecoration = BoxDecoration(
    color: Colors.red,
    borderRadius: BorderRadius.circular(4),
  );

  // Dialog decorations
  static const BoxDecoration dialogContainerDecoration = BoxDecoration(
    color: dialogBackgroundColor,
    borderRadius: BorderRadius.all(Radius.circular(16)),
  );

  static const BoxDecoration dialogHeaderDecoration = BoxDecoration(
    color: dialogPrimaryColor,
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(16),
      topRight: Radius.circular(16),
    ),
  );

  static const BoxDecoration dialogFooterDecoration = BoxDecoration(
    color: dialogFooterColor,
    borderRadius: BorderRadius.only(
      bottomLeft: Radius.circular(16),
      bottomRight: Radius.circular(16),
    ),
  );

  static BoxDecoration dialogImageDecoration = BoxDecoration(
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.1),
        blurRadius: 8,
        offset: const Offset(0, 4),
      ),
    ],
  );

  static BoxDecoration dialogIconContainerDecoration = BoxDecoration(
    color: dialogIconBackgroundColor,
    borderRadius: BorderRadius.circular(8),
  );

  static BoxDecoration dialogDiscountTagDecoration = BoxDecoration(
    color: dialogDiscountBackgroundColor,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: dialogDiscountBorderColor!),
  );

  // === INPUT DECORATIONS ===
  static InputDecoration searchFieldDecoration = InputDecoration(
    hintText: 'Cari produk ....',
    hintStyle: searchHintStyle,
    prefixIcon: const Icon(Icons.search, color: Colors.grey),
    border: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.black),
      borderRadius: BorderRadius.circular(8.0),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.0),
      borderSide: const BorderSide(color: Colors.black),
    ),
  );

  // === DIMENSIONS ===
  static const double productItemHeight = 110.0;
  static const double productImageSize = 110.0;
  static const double quantityButtonSize = 32.0;
  static const double checkoutButtonHeight = 50.0;
  static const double headerLogoSize = 40.0;
  static const double headerLogoIconSize = 24.0;
  static const double defaultIconSize = 18.0;

  // Dialog dimensions
  static const double dialogMaxWidth = 400.0;
  static const double dialogImageSize = 150.0;
  static const double dialogIconSize = 24.0;
  static const double dialogDetailIconSize = 20.0;
  static const double dialogDiscountIconSize = 16.0;

  // === BORDER RADIUS ===
  static const BorderRadius quantityButtonBorderRadius = BorderRadius.all(
    Radius.circular(20),
  );

  // === DURATIONS ===
  static const Duration snackBarDuration = Duration(seconds: 2);

  // === PADDING ===
  static const EdgeInsets discountBadgePadding = EdgeInsets.symmetric(
    horizontal: 4,
    vertical: 2,
  );
  static const EdgeInsets quantityDisplayPaddings = EdgeInsets.symmetric(
    horizontal: 6,
  );
  static const EdgeInsets checkoutButtonPadding = EdgeInsets.symmetric(
    horizontal: 20,
  );
  static const EdgeInsets allSidesPadding = EdgeInsets.all(20);
  static const EdgeInsets smallAllSidesPadding = EdgeInsets.all(8);
  static const EdgeInsets bottomOnlyPadding = EdgeInsets.only(bottom: 90);
  static const EdgeInsets topPadding = EdgeInsets.only(
    top: 50,
    left: 20,
    right: 20,
  );
  static const EdgeInsets rightOnlyPadding = EdgeInsets.only(right: 10);

  // Dialog padding
  static const EdgeInsets dialogHeaderPadding = EdgeInsets.all(16);
  static const EdgeInsets dialogContentPadding = EdgeInsets.all(20);
  static const EdgeInsets dialogFooterPadding = EdgeInsets.all(16);
  static const EdgeInsets dialogIconPadding = EdgeInsets.all(8);
  static const EdgeInsets dialogDiscountTagPadding = EdgeInsets.symmetric(
    horizontal: 12,
    vertical: 6,
  );

  // === SPACING ===
  static const SizedBox defaultVerticalSpacing = SizedBox(height: 20);
  static const SizedBox smallVerticalSpacing = SizedBox(height: 1);
  static const SizedBox listItemVerticalSpacing = SizedBox(height: 15);
  static const SizedBox discountHorizontalSpacing = SizedBox(width: 6);
  static const SizedBox checkoutHorizontalSpacing = SizedBox(width: 8);
  static const SizedBox headerHorizontalSpacing = SizedBox(width: 8);
  static const SizedBox headerLogoSpacing = SizedBox(width: 12);

  // Dialog spacing
  static const SizedBox dialogHeaderSpacing = SizedBox(width: 8);
  static const SizedBox dialogDetailSpacing = SizedBox(height: 16);
  static const SizedBox dialogPriceSpacing = SizedBox(height: 12);
  static const SizedBox dialogDiscountSpacing = SizedBox(height: 8);
  static const SizedBox dialogIconSpacing = SizedBox(width: 12);
  static const SizedBox dialogValueSpacing = SizedBox(height: 2);
  static const SizedBox dialogDiscountIconSpacing = SizedBox(width: 4);

  // === CONSTRAINTS ===
  static const BoxConstraints quantityDisplayConstraints = BoxConstraints(
    minWidth: 35,
  );

  // Dialog constraints
  static const BoxConstraints dialogConstraints = BoxConstraints(
    maxWidth: dialogMaxWidth,
  );

  static const BoxConstraints dialogButtonConstraints = BoxConstraints();

  // === ICONS ===
  static const IconData warningIcon = Icons.warning;
  static const IconData addIcon = Icons.add_box;
  static const IconData manageIcon = Icons.manage_accounts;
  static const IconData clearIcon = Icons.clear;
  static const IconData removeIcon = Icons.remove;
  static const IconData addQuantityIcon = Icons.add;
  static const IconData cartIcon = Icons.shopping_cart_outlined;
  static const IconData storeIcon = Icons.store;

  // Dialog icons
  static const IconData dialogInfoIcon = Icons.info_outline;
  static const IconData dialogCloseIcon = Icons.close;
  static const IconData dialogProductIcon = Icons.shopping_bag;
  static const IconData dialogStockIcon = Icons.inventory;
  static const IconData dialogPriceIcon = Icons.attach_money;
  static const IconData dialogDiscountIcon = Icons.local_offer;
  static const IconData dialogCartItemIcon = Icons.shopping_cart;
  static const IconData dialogDateIcon = Icons.schedule;

  // === BUTTON STYLES ===
  static ButtonStyle dialogButtonStyles = ElevatedButton.styleFrom(
    backgroundColor: const Color.fromARGB(255, 0, 0, 0),
    foregroundColor: Colors.white,
    padding: const EdgeInsets.symmetric(vertical: 12),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
  );
}

// Tambahkan ke file cashier_styles.dart

class RibbonTagStyles {
  // Colors
  static const Color bestSellerColor = Colors.orange;
  static const Color newProductColor = Colors.green;
  static const Color discountColor = Colors.red;

  // Tag dimensions
  static const double ribbonMinWidth = 60.0;
  static const double ribbonMaxWidth = 80.0;
  static const double ribbonHeight = 24.0;

  // Padding
  static const EdgeInsets ribbonPadding = EdgeInsets.symmetric(
    horizontal: 12.0,
    vertical: 6.0,
  );

  // Position
  static const double ribbonTopOffset = 8.0;
  static const double ribbonLeftOffset = -8.0;
  static const double ribbonRightOffset = -8.0;

  // Text style
  static const TextStyle ribbonTextStyle = TextStyle(
    color: Colors.white,
    fontSize: 10,
    fontWeight: FontWeight.bold,
    shadows: [
      Shadow(
        offset: Offset(0.5, 0.5),
        blurRadius: 1.0,
        color: Colors.black26,
      ),
    ],
  );

  // Shadow opacity
  static const double shadowOpacity = 0.3;
}
