// products/styles/add_product_styles.dart
import 'package:flutter/material.dart';

class AddProductStyles {
  // ======================== COLORS ========================
  static const Color backgroundColor = Colors.white;
  static const Color appBarColor = Colors.white;
  static const Color appBarForegroundColor = Colors.black;
  static const Color primaryColor = Colors.black;
  static const Color successColor = Colors.green;
  static const Color errorColor = Colors.red;
  static const Color borderColor = Colors.grey;
  static const Color primaryTextColor = Colors.black;
  static const Color secondaryTextColor = Colors.grey;
  static const Color hintTextColor = Colors.grey;
  static const Color selectedImageBorderColor = Colors.blue;
  static const Color loadingIndicatorColor = Colors.white;

  // Background Colors
  static Color get imageContainerColor => Colors.grey[50] ?? Colors.grey;
  static Color get imageErrorColor => Colors.grey[300] ?? Colors.grey;

  // ======================== TEXT STYLES ========================
  static const TextStyle appBarTextStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: appBarForegroundColor,
  );

  static const TextStyle titleStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: primaryTextColor,
  );

  static const TextStyle sectionLabelStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: primaryTextColor,
  );

  static const TextStyle hintTextStyle = TextStyle(
    color: hintTextColor,
  );

  static const TextStyle errorTextStyle = TextStyle(
    color: errorColor,
    fontSize: 12,
  );

  static const TextStyle buttonTextStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: Colors.white,
  );

  static const TextStyle imagePlaceholderTextStyle = TextStyle(
    color: secondaryTextColor,
    fontSize: 14,
  );

  static const TextStyle imageErrorTextStyle = TextStyle(
    color: secondaryTextColor,
    fontSize: 12,
  );

  static const TextStyle modalTitleStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: primaryTextColor,
  );

  // ======================== INPUT DECORATIONS ========================
  static InputDecoration getInputDecoration({
    required String hintText,
    required IconData prefixIcon,
    String? prefixText,
  }) {
    return InputDecoration(
      hintText: hintText,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: primaryColor),
      ),
      prefixIcon: Icon(prefixIcon),
      prefixText: prefixText,
    );
  }

  // ======================== BOX DECORATIONS ========================
  static BoxDecoration imageContainerDecoration = BoxDecoration(
    border: Border.all(color: borderColor),
    borderRadius: BorderRadius.circular(8),
    color: imageContainerColor,
  );

  static BoxDecoration imageErrorDecoration = BoxDecoration(
    color: imageErrorColor,
    borderRadius: BorderRadius.circular(8),
  );

  static BoxDecoration getImagePickerDecoration(bool isSelected) {
    return BoxDecoration(
      border: Border.all(
        color: isSelected ? selectedImageBorderColor : borderColor,
        width: isSelected ? 3 : 1,
      ),
      borderRadius: BorderRadius.circular(8),
    );
  }

  // ======================== BUTTON STYLES ========================
  static ButtonStyle get primaryButtonStyle => ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      );

  // ======================== PADDINGS AND MARGINS ========================
  static const EdgeInsets scaffoldPadding = EdgeInsets.all(20);
  static const EdgeInsets modalPadding = EdgeInsets.all(16);
  static const EdgeInsets formFieldMargin = EdgeInsets.only(bottom: 20);
  static const EdgeInsets sectionMargin = EdgeInsets.only(bottom: 8);

  // ======================== SIZES ========================
  static const double appBarElevation = 0;
  static const double imageContainerHeight = 150;
  static const double buttonHeight = 50;
  static const double modalHeight = 400;
  static const double imagePickerCrossAxisCount = 3;
  static const double imagePickerSpacing = 8;
  static const double borderRadius = 8;
  static const double imagePlaceholderIconSize = 40;
  static const double imageErrorIconSize = 40;
  static const double loadingIndicatorSize = 20;
  static const double loadingIndicatorStrokeWidth = 2;

  // ======================== SPACING ========================
  static const SizedBox smallVerticalSpacing = SizedBox(height: 8);
  static const SizedBox mediumVerticalSpacing = SizedBox(height: 16);
  static const SizedBox largeVerticalSpacing = SizedBox(height: 20);
  static const SizedBox extraLargeVerticalSpacing = SizedBox(height: 40);

  // ======================== GRID DELEGATE ========================
  static const SliverGridDelegateWithFixedCrossAxisCount
      imagePickerGridDelegate = SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 3,
    crossAxisSpacing: imagePickerSpacing,
    mainAxisSpacing: imagePickerSpacing,
  );

  // ======================== AVAILABLE IMAGES ========================
  static const List<String> availableImages = [
    'assets/images/Aqua 600ml.jpg',
    'assets/images/Aqua Botol.jpg',
    'assets/images/Chitato Mi Goreng .jpg.png',
    'assets/images/Chitato Sapi Panggang.png',
    'assets/images/Coca Cola 330ml.jpg',
    'assets/images/Frestea 350ml.png',
    'assets/images/GAMBAR1.jpeg',
    'assets/images/GAMBAR2.jpeg',
    'assets/images/GAMBAR3.jpeg',
    'assets/images/GAMBAR4.jpeg',
    'assets/images/GAMBAR5.jpeg',
    'assets/images/GAMBAR6.jpeg',
    'assets/images/Golda Coffe 240ml.jpg.webp',
    'assets/images/Gudang Garam Internasional isi 16.png',
    'assets/images/Kopiko Botol 240ml.jpg',
    'assets/images/LA Ice.png',
    'assets/images/Nutriboost Orange 300ml.png',
    'assets/images/Nutriboost Strawberry 300ml.png',
    'assets/images/Sampoerna Mild.png',
    'assets/images/default_product.png',
  ];

  // Default Image
  static String get defaultImage => availableImages.last;

  // ======================== FORM LABELS ========================
  static const String pageTitle = 'Tambah Produk';
  static const String formTitle = 'Informasi Produk';
  static const String imageLabel = 'Gambar Produk';
  static const String nameLabel = 'Nama Produk';
  static const String priceLabel = 'Harga';
  static const String stockLabel = 'Stok';
  static const String saveButtonText = 'Simpan Produk';
  static const String imagePlaceholderText = 'Tap untuk memilih gambar';
  static const String imageErrorText = 'Gambar tidak tersedia';
  static const String modalTitle = 'Pilih Gambar Produk';

  // ======================== FORM HINTS ========================
  static const String nameHint = 'Masukkan nama produk';
  static const String priceHint = 'Masukkan harga produk';
  static const String stockHint = 'Masukkan jumlah stok';
  static const String pricePrefix = 'Rp ';

  // ======================== SUCCESS/ERROR MESSAGES ========================
  static const String saveSuccessMessage = 'Produk berhasil ditambahkan!';
  static String getErrorMessage(String error) => 'Error: $error';

  // ======================== VALIDATION MESSAGES ========================
  static const String nameRequiredMessage = 'Nama produk harus diisi';
  static const String nameMinLengthMessage = 'Nama produk minimal 2 karakter';
  static const String priceRequiredMessage = 'Harga harus diisi';
  static const String priceValidMessage = 'Harga harus berupa angka yang valid';
  static const String stockRequiredMessage = 'Stok harus diisi';
  static const String stockValidMessage = 'Stok harus berupa angka yang valid';

  // ======================== FORM ICONS ========================
  static const IconData nameIcon = Icons.shopping_bag;
  static const IconData priceIcon = Icons.attach_money;
  static const IconData stockIcon = Icons.inventory;
  static const IconData imagePlaceholderIcon = Icons.add_photo_alternate;
  static const IconData imageErrorIcon = Icons.image_not_supported;
  static const IconData backIcon = Icons.arrow_back;

  // ======================== VALIDATION METHODS ========================
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return nameRequiredMessage;
    }
    if (value.trim().length < 2) {
      return nameMinLengthMessage;
    }
    return null;
  }

  static String? validatePrice(String? value) {
    if (value == null || value.isEmpty) {
      return priceRequiredMessage;
    }
    final price = int.tryParse(value);
    if (price == null || price <= 0) {
      return priceValidMessage;
    }
    return null;
  }

  static String? validateStock(String? value) {
    if (value == null || value.isEmpty) {
      return stockRequiredMessage;
    }
    final stock = int.tryParse(value);
    if (stock == null || stock < 0) {
      return stockValidMessage;
    }
    return null;
  }
}
