import 'package:flutter/material.dart';

class AuthStyles {
  // Colors
  static const Color primaryColor = Colors.black;
  static const Color backgroundColor = Color(0xFFF5F5F5);
  static const Color whiteColor = Colors.white;
  static const Color greyColor = Colors.grey;
  static const Color successColor = Colors.green;
  static const Color errorColor = Colors.red;

  // Spacing
  static const double defaultPadding = 24.0;
  static const double smallSpacing = 8.0;
  static const double largeSpacing = 20.0;
  static const double extraLargeSpacing = 40.0;
  static const double topSpacing = 60.0;
  static const double bottomSpacing = 50.0;

  // Sizes
  static const double logoSize = 100.0;
  static const double iconSize = 50.0;
  static const double buttonHeight = 50.0;
  static const double defaultRadius = 12.0;
  static const double logoRadius = 20.0;
  static const double inputBorderWidth = 2.0;
  static const double loadingIndicatorSize = 20.0;
  static const double loadingStrokeWidth = 2.0;
  static const double dialogSpacing = 16.0;

  // Messages
  static const String appTitle = 'MarketKu';
  static const String loginSubtitle = 'Silakan login untuk melanjutkan';
  static const String footerText = 'Aplikasi Manajemen Toko';
  static const String registerTitle = 'Daftar Akun Baru';
  static const String welcomeMessage = 'Selamat datang';
  static const String loginErrorMessage = 'Username atau password salah!';
  static const String usernameRequiredError = 'Username tidak boleh kosong';
  static const String passwordRequiredError = 'Password tidak boleh kosong';
  static const String usernameMinLengthError = 'Username minimal 3 karakter';
  static const String passwordMinLengthError = 'Password minimal 6 karakter';
  static const String usernameExistsError = 'Username sudah digunakan!';
  static const String registrationSuccessMessage = 'Akun berhasil dibuat! Silakan login.';
  static const String registrationFailedError = 'Gagal membuat akun';

  // Text Styles
  static const TextStyle titleStyle = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: primaryColor,
  );

  static const TextStyle subtitleStyle = TextStyle(
    fontSize: 16,
    color: greyColor,
  );

  static const TextStyle buttonTextStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle linkTextStyle = TextStyle(
    color: primaryColor,
    fontWeight: FontWeight.w600,
    decoration: TextDecoration.underline,
  );

  static const TextStyle greyTextStyle = TextStyle(
    color: greyColor,
  );

  static const TextStyle footerTextStyle = TextStyle(
    color: greyColor,
    fontSize: 12,
  );

  static const TextStyle dialogTitleStyle = TextStyle(
    fontWeight: FontWeight.bold,
  );

  // Input Decoration
  static InputDecoration getInputDecoration({
    required String labelText,
    required String hintText,
    required IconData prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      labelText: labelText,
      hintText: hintText,
      prefixIcon: Icon(prefixIcon),
      suffixIcon: suffixIcon,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(defaultRadius),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(defaultRadius),
        borderSide: const BorderSide(
          color: primaryColor,
          width: inputBorderWidth,
        ),
      ),
      filled: true,
      fillColor: whiteColor,
    );
  }

  // Button Styles
  static ButtonStyle get primaryButtonStyle => ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: whiteColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(defaultRadius),
        ),
        elevation: 2,
      );

  static ButtonStyle get secondaryButtonStyle => TextButton.styleFrom(
        foregroundColor: primaryColor,
      );

  // Container Decorations
  static BoxDecoration get logoDecoration => BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(logoRadius),
      );

  // Loading Widget
  static Widget get loadingWidget => const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: loadingIndicatorSize,
            height: loadingIndicatorSize,
            child: CircularProgressIndicator(
              strokeWidth: loadingStrokeWidth,
              valueColor: AlwaysStoppedAnimation<Color>(whiteColor),
            ),
          ),
          SizedBox(width: 10),
          Text('Memuat...'),
        ],
      );

  // Snackbar Styles
  static SnackBar getSuccessSnackBar(String message) {
    return SnackBar(
      content: Row(
        children: [
          const Icon(Icons.check_circle_outline, color: whiteColor),
          const SizedBox(width: 10),
          Text(message),
        ],
      ),
      backgroundColor: successColor,
      duration: const Duration(seconds: 2),
    );
  }

  static SnackBar getErrorSnackBar(String message) {
    return SnackBar(
      content: Row(
        children: [
          const Icon(Icons.error_outline, color: whiteColor),
          const SizedBox(width: 10),
          Text(message),
        ],
      ),
      backgroundColor: errorColor,
      duration: const Duration(seconds: 3),
    );
  }
}