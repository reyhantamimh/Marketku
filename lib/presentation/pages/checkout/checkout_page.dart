import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../loading/loading_page.dart';

// =====================================
// CHECKOUT STYLES CLASS
// =====================================
class CheckoutStyles {
  // Colors
  static const Color primaryColor = Colors.black;
  static const Color whiteColor = Colors.white;
  static const Color errorColor = Colors.red;
  static const Color backgroundColor = Colors.white;
  static const Color cardColor = Colors.white;

  // Spacing
  static const double defaultPadding = 16.0;
  static const double cardPadding = 12.0;
  static const double smallSpacing = 5.0;
  static const double mediumSpacing = 10.0;
  static const double largeSpacing = 20.0;
  static const double buttonMargin = 20.0;

  // Border Radius
  static const double cardRadius = 10.0;
  static const double buttonRadius = 10.0;

  // Sizes
  static const double cardElevation = 3.0;
  static const double buttonHeight = 50.0;
  static const double dividerThickness = 2.0;

  // Text Styles
  static const TextStyle titleStyle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle productNameStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle subtotalStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle totalStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle buttonTextStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: whiteColor,
  );

  static const TextStyle dialogTitleStyle = TextStyle(
    fontWeight: FontWeight.bold,
  );

  static const TextStyle errorTextStyle = TextStyle(
    color: errorColor,
  );

  // AppBar Theme
  static AppBarTheme get appBarTheme => const AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: whiteColor,
        elevation: 0,
        centerTitle: false,
      );

  // Card Decoration
  static ShapeBorder get cardShape => RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(cardRadius),
      );

  static EdgeInsets get cardMargin => const EdgeInsets.symmetric(vertical: 8.0);

  // Input Decoration
  static InputDecoration get paymentInputDecoration => const InputDecoration(
        labelText: 'Jumlah Bayar',
        hintText: 'Masukkan jumlah bayar',
        border: OutlineInputBorder(),
      );

  // Button Decoration
  static BoxDecoration get primaryButtonDecoration => const BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.all(Radius.circular(buttonRadius)),
      );

  static EdgeInsets get buttonMarginAll => const EdgeInsets.all(buttonMargin);

  // Snackbar Styles
  static SnackBar getErrorSnackBar(String message) {
    return SnackBar(
      content: Row(
        children: [
          const Icon(
            Icons.error_outline,
            color: errorColor,
          ),
          const SizedBox(width: mediumSpacing),
          Text(
            message,
            style: errorTextStyle,
          ),
        ],
      ),
      backgroundColor: whiteColor,
      duration: const Duration(seconds: 3),
    );
  }

  // Dialog Styles
  static Widget buildConfirmationDialog({
    required VoidCallback onCancel,
    required VoidCallback onConfirm,
  }) {
    return AlertDialog(
      title: const Text("Konfirmasi", style: dialogTitleStyle),
      content: const Text("Apakah barang yang akan dibayar sudah benar?"),
      actions: [
        TextButton(
          onPressed: onCancel,
          child: const Text("Batal"),
        ),
        TextButton(
          onPressed: onConfirm,
          child: const Text("Konfirmasi"),
        ),
      ],
    );
  }

  // Product Card Widget
  static Widget buildProductCard({
    required String productName,
    required String priceText,
    required String quantityText,
    required String subtotalText,
  }) {
    return Card(
      margin: cardMargin,
      elevation: cardElevation,
      shape: cardShape,
      child: Padding(
        padding: const EdgeInsets.all(cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              productName,
              style: productNameStyle,
            ),
            const SizedBox(height: smallSpacing),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(priceText),
                Text(quantityText),
              ],
            ),
            const SizedBox(height: smallSpacing),
            Text(
              subtotalText,
              style: subtotalStyle,
            ),
          ],
        ),
      ),
    );
  }

  // Total Row Widget
  static Widget buildTotalRow({
    required String totalText,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Total Harga",
          style: totalStyle,
        ),
        Text(
          totalText,
          style: totalStyle,
        ),
      ],
    );
  }

  // Payment Button Widget
  static Widget buildPaymentButton({
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: buttonMarginAll,
        height: buttonHeight,
        width: double.infinity,
        decoration: primaryButtonDecoration,
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Bayar Sekarang",
              style: buttonTextStyle,
            ),
            SizedBox(width: mediumSpacing),
            Icon(
              Icons.shopping_cart_checkout_outlined,
              color: whiteColor,
            ),
          ],
        ),
      ),
    );
  }

  // Divider Widget
  static Widget get divider => const Divider(thickness: dividerThickness);

  // Spacing Widgets
  static Widget get smallSpacingWidget => const SizedBox(height: smallSpacing);
  static Widget get mediumSpacingWidget => const SizedBox(height: mediumSpacing);
  static Widget get largeSpacingWidget => const SizedBox(height: largeSpacing);
}

// =====================================
// CHECKOUT PAGE CLASS
// =====================================
class CheckoutPage extends StatefulWidget {
  final List<Map<String, dynamic>> purchasedProducts;
  final int totalHarga;

  const CheckoutPage({
    super.key,
    required this.purchasedProducts,
    required this.totalHarga,
  });

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final TextEditingController _bayarController = TextEditingController();

  @override
  void dispose() {
    _bayarController.dispose();
    super.dispose();
  }

  // =====================================
  // HELPER METHODS
  // =====================================
  String formatRupiah(int amount) {
    final format = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ');
    return format.format(amount);
  }

  // Fungsi untuk mendapatkan harga yang sesuai (dengan atau tanpa diskon)
  int _getEffectivePrice(Map<String, dynamic> product) {
    return product['hasDiscount'] == true
        ? product['discountedPrice'] as int
        : product['price'] as int;
  }

  // =====================================
  // DIALOG & NAVIGATION METHODS
  // =====================================
  void _showConfirmationDialog() {
    final int jumlahBayar = int.tryParse(_bayarController.text) ?? 0;

    if (jumlahBayar < widget.totalHarga) {
      ScaffoldMessenger.of(context).showSnackBar(
        CheckoutStyles.getErrorSnackBar('Jumlah bayar tidak cukup!'),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => CheckoutStyles.buildConfirmationDialog(
        onCancel: () => Navigator.pop(context),
        onConfirm: () => _handleConfirmation(jumlahBayar),
      ),
    );
  }

  void _handleConfirmation(int jumlahBayar) {
    Navigator.pop(context); // Tutup dialog
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StruckPage(
          purchasedProducts: widget.purchasedProducts,
          totalHarga: widget.totalHarga,
          jumlahBayar: jumlahBayar,
        ),
      ),
    );
  }

  // =====================================
  // UI BUILDING METHODS
  // =====================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(CheckoutStyles.defaultPadding),
        child: Column(
          children: [
            _buildTitle(),
            CheckoutStyles.mediumSpacingWidget,
            _buildProductList(),
            CheckoutStyles.divider,
            _buildTotalSection(),
            CheckoutStyles.largeSpacingWidget,
            _buildPaymentInput(),
            CheckoutStyles.largeSpacingWidget,
            _buildPaymentButton(),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text("Checkout"),
      backgroundColor: CheckoutStyles.primaryColor,
      foregroundColor: CheckoutStyles.whiteColor,
    );
  }

  Widget _buildTitle() {
    return const Text(
      "Detail Pembelian",
      style: CheckoutStyles.titleStyle,
    );
  }

  Widget _buildProductList() {
    return Expanded(
      child: ListView.builder(
        itemCount: widget.purchasedProducts.length,
        itemBuilder: (context, index) {
          final product = widget.purchasedProducts[index];
          final int effectivePrice = _getEffectivePrice(product);
          final int totalPerItem = effectivePrice * (product['quantity'] as int);

          return _buildProductCard(product, effectivePrice, totalPerItem);
        },
      ),
    );
  }

  Widget _buildProductCard(
      Map<String, dynamic> product, int effectivePrice, int totalPerItem) {
    final bool hasDiscount = product['hasDiscount'] == true;
    final int originalPrice = product['price'] as int;
    final int discountPercentage = hasDiscount ? product['discount'].toInt() : 0;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Name
            Text(
              product['name'],
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            // Price Display (with or without discount)
            if (hasDiscount) ...[
              Row(
                children: [
                  Text(
                    formatRupiah(originalPrice),
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      '-$discountPercentage%',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                formatRupiah(effectivePrice),
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ] else ...[
              Text(
                "Harga Satuan: ${formatRupiah(effectivePrice)}",
                style: const TextStyle(fontSize: 14),
              ),
            ],

            // Quantity
            const SizedBox(height: 4),
            Text(
              "Qty: ${product['quantity']}",
              style: const TextStyle(fontSize: 14),
            ),

            // Subtotal
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 4),
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: Colors.grey, width: 0.5),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Subtotal:",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    formatRupiah(totalPerItem),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalSection() {
    return CheckoutStyles.buildTotalRow(
      totalText: formatRupiah(widget.totalHarga),
    );
  }

  Widget _buildPaymentInput() {
    return TextField(
      controller: _bayarController,
      keyboardType: TextInputType.number,
      decoration: CheckoutStyles.paymentInputDecoration,
    );
  }

  Widget _buildPaymentButton() {
    return CheckoutStyles.buildPaymentButton(
      onTap: _showConfirmationDialog,
    );
  }
}