// receipt/receipt_view_page.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/services/database_helper.dart';
import '../../../data/models/transaction_model.dart';

class ReceiptViewPage extends StatefulWidget {
  final int transactionId;

  const ReceiptViewPage({
    super.key,
    required this.transactionId,
  });

  @override
  State<ReceiptViewPage> createState() => _ReceiptViewPageState();
}

class _ReceiptViewPageState extends State<ReceiptViewPage>
    with TickerProviderStateMixin {
  // ===================
  // STYLES & CONSTANTS
  // ===================

  // Colors
  static const Color primaryColor = Colors.black;
  static const Color backgroundColor = Colors.white;
  static const Color textSecondaryColor = Colors.grey;

  // Decorations
  static BoxDecoration get successContainerDecoration => BoxDecoration(
        color: Colors.green[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green[200]!),
      );

  static BoxDecoration get successIconDecoration => BoxDecoration(
        color: Colors.green[600],
        shape: BoxShape.circle,
      );

  static BoxDecoration get productContainerDecoration => BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      );

  // Button Styles
  static ButtonStyle get primaryButtonStyle => ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: backgroundColor,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        elevation: 2,
      );

  static ButtonStyle get retryButtonStyle => ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: backgroundColor,
      );

  // Text Styles
  static const TextStyle appBarTitleStyle = TextStyle(
    color: Colors.white,
  );

  static const TextStyle shopNameStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle shopAddressStyle = TextStyle(
    fontSize: 14,
  );

  static const TextStyle shopPhoneStyle = TextStyle(
    fontSize: 14,
  );

  static const TextStyle successTitleStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.green,
  );

  static const TextStyle successSubtitleStyle = TextStyle(
    fontSize: 14,
    color: Colors.green,
  );

  static const TextStyle sectionTitleStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle transactionLabelStyle = TextStyle(
    fontSize: 12,
    color: Colors.grey,
  );

  static const TextStyle transactionValueStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle productNameStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  static TextStyle get productDetailsStyle => TextStyle(
        fontSize: 14,
        color: Colors.grey[600],
      );

  static const TextStyle productPriceStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle summaryLabelStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle summaryValueStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle summaryTotalLabelStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  static TextStyle get summaryTotalValueStyle => TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.green[700],
      );

  static const TextStyle footerStyle = TextStyle(
    fontSize: 14,
    fontStyle: FontStyle.italic,
  );

  static const TextStyle buttonTextStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle loadingTextStyle = TextStyle(
    fontSize: 16,
    color: Colors.grey,
  );

  static const TextStyle errorTitleStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle errorMessageStyle = TextStyle(
    color: Colors.grey,
  );

  static const TextStyle notFoundTitleStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle notFoundMessageStyle = TextStyle(
    color: Colors.grey,
  );

  // Padding and Margins
  static const EdgeInsets pagePadding = EdgeInsets.all(16);
  static const EdgeInsets successContainerPadding = EdgeInsets.all(16);
  static const EdgeInsets successContainerMargin = EdgeInsets.only(bottom: 24);
  static const EdgeInsets productContainerPadding = EdgeInsets.all(16);
  static const EdgeInsets productContainerMargin = EdgeInsets.only(bottom: 12);

  // Sizes
  static const double successIconSize = 40;
  static const double errorIconSize = 64;
  static const double notFoundIconSize = 64;
  static const double checkIconSize = 24;

  // Spacing
  static const SizedBox smallSpacing = SizedBox(height: 8);
  static const SizedBox mediumSpacing = SizedBox(height: 16);
  static const SizedBox largeSpacing = SizedBox(height: 24);
  static const SizedBox extraLargeSpacing = SizedBox(height: 32);
  static const SizedBox smallHorizontalSpacing = SizedBox(width: 8);
  static const SizedBox mediumHorizontalSpacing = SizedBox(width: 12);

  // Dividers
  static const Divider sectionDivider = Divider(height: 32);

  // ===================
  // CLASS VARIABLES
  // ===================

  final DatabaseHelper _databaseHelper = DatabaseHelper();
  late Future<TransactionModel?> _transactionFuture;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  // ===================
  // LIFECYCLE METHODS
  // ===================

  @override
  void initState() {
    super.initState();
    _transactionFuture = _loadTransaction();
    _setupAnimations();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  // ===================
  // PRIVATE METHODS
  // ===================

  void _setupAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));
  }

  Future<TransactionModel?> _loadTransaction() async {
    try {
      print('Loading transaction with ID: ${widget.transactionId}');
      final transaction =
          await _databaseHelper.getTransactionById(widget.transactionId);
      print('Transaction loaded: ${transaction?.toMap()}');

      if (transaction != null) {
        _animationController.forward();
      }

      return transaction;
    } catch (e) {
      print('Error loading transaction: $e');
      return null;
    }
  }

  void _backToHome() {
    Navigator.popUntil(context, (route) => route.isFirst);
  }

  // ===================
  // BUILD METHODS
  // ===================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: const Text('Struk Pembayaran', style: appBarTitleStyle),
      backgroundColor: primaryColor,
      foregroundColor: backgroundColor,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: _backToHome,
      ),
    );
  }

  Widget _buildBody() {
    return FutureBuilder<TransactionModel?>(
      future: _transactionFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _buildLoadingState();
        }

        if (snapshot.hasError) {
          return _buildErrorState(snapshot.error.toString());
        }

        if (!snapshot.hasData || snapshot.data == null) {
          return _buildNotFoundState();
        }

        return _buildReceiptContent(snapshot.data!);
      },
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(primaryColor),
          ),
          mediumSpacing,
          Text(
            'Memuat struk pembayaran...',
            style: loadingTextStyle,
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: errorIconSize,
            color: Colors.red,
          ),
          mediumSpacing,
          const Text(
            'Gagal memuat struk',
            style: errorTitleStyle,
          ),
          smallSpacing,
          Text(
            'Error: $error',
            textAlign: TextAlign.center,
            style: errorMessageStyle,
          ),
          mediumSpacing,
          ElevatedButton(
            onPressed: () {
              setState(() {
                _transactionFuture = _loadTransaction();
              });
            },
            style: retryButtonStyle,
            child: const Text('Coba Lagi'),
          ),
        ],
      ),
    );
  }

  Widget _buildNotFoundState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.receipt_long_outlined,
            size: notFoundIconSize,
            color: textSecondaryColor,
          ),
          mediumSpacing,
          const Text(
            'Struk tidak ditemukan',
            style: notFoundTitleStyle,
          ),
          smallSpacing,
          Text(
            'ID Transaksi: ${widget.transactionId}',
            style: notFoundMessageStyle,
          ),
          mediumSpacing,
          ElevatedButton(
            onPressed: _backToHome,
            style: retryButtonStyle,
            child: const Text('Kembali ke Beranda'),
          ),
        ],
      ),
    );
  }

  Widget _buildReceiptContent(TransactionModel transaction) {
    final formatRupiah = NumberFormat.simpleCurrency(locale: 'id_ID');
    final transactionId =
        'TRX${transaction.createdAt.year}${widget.transactionId.toString().padLeft(4, '0')}';

    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: SingleChildScrollView(
          child: Padding(
            padding: pagePadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSuccessIndicator(),
                _buildShopHeader(),
                sectionDivider,
                _buildTransactionInfo(transaction, transactionId),
                largeSpacing,
                _buildProductsList(transaction, formatRupiah),
                sectionDivider,
                _buildSummary(transaction, formatRupiah),
                extraLargeSpacing,
                _buildFooter(),
                extraLargeSpacing,
                _buildHomeButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessIndicator() {
    return Container(
      width: double.infinity,
      padding: successContainerPadding,
      margin: successContainerMargin,
      decoration: successContainerDecoration,
      child: Row(
        children: [
          Container(
            width: successIconSize,
            height: successIconSize,
            decoration: successIconDecoration,
            child: const Icon(
              Icons.check,
              color: backgroundColor,
              size: checkIconSize,
            ),
          ),
          mediumHorizontalSpacing,
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pembayaran Berhasil!',
                  style: successTitleStyle,
                ),
                SizedBox(height: 2),
                Text(
                  'Transaksi telah disimpan',
                  style: successSubtitleStyle,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShopHeader() {
    return const Center(
      child: Column(
        children: [
          Text(
            'Warung Sumber Rezeki',
            style: shopNameStyle,
          ),
          smallSpacing,
          Text(
            'Alamat: Ps. Kramat Jati Jl. Raya Bogor\nRT 001/RW 004 No.4',
            textAlign: TextAlign.center,
            style: shopAddressStyle,
          ),
          SizedBox(height: 4),
          Text(
            'Telepon: +62 812-123456789',
            style: shopPhoneStyle,
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionInfo(
      TransactionModel transaction, String transactionId) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'No. Transaksi',
              style: transactionLabelStyle,
            ),
            Text(
              transactionId,
              style: transactionValueStyle,
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text(
              'Tanggal',
              style: transactionLabelStyle,
            ),
            Text(
              DateFormat('dd/MM/yyyy HH:mm').format(transaction.createdAt),
              style: transactionValueStyle,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProductsList(
      TransactionModel transaction, NumberFormat formatRupiah) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Daftar Produk:',
          style: sectionTitleStyle,
        ),
        mediumSpacing,
        ...transaction.products
            .map((product) => _buildProductItem(product, formatRupiah)),
      ],
    );
  }

  Widget _buildProductItem(
      Map<String, dynamic> product, NumberFormat formatRupiah) {
    final name = product['name'] ?? 'Unknown Product';
    final originalPrice = product['price'] as int? ?? 0;
    final quantity = product['quantity'] as int? ?? 0;
    final discount = (product['discount'] ?? 0.0).toDouble();

    // Calculate discount amount and final price
    final discountAmount =
        discount > 0 ? (originalPrice * discount / 100).round() : 0;
    final finalPrice = originalPrice - discountAmount;
    final subtotal = finalPrice * quantity;

    return Container(
      margin: productContainerMargin,
      padding: productContainerPadding,
      decoration: productContainerDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: productNameStyle),
                    const SizedBox(height: 4),
                    if (discount > 0) ...[
                      // Show original price with strikethrough
                      Text(
                        '${formatRupiah.format(originalPrice)} (Coret)',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      // Show discount info
                      Text(
                        'Diskon ${discount.toStringAsFixed(0)}% (-${formatRupiah.format(discountAmount)})',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.red[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      // Show final price
                      Text(
                        '${formatRupiah.format(finalPrice)} x $quantity',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.green[700],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ] else ...[
                      // No discount, show normal price
                      Text(
                        '${formatRupiah.format(originalPrice)} x $quantity',
                        style: productDetailsStyle,
                      ),
                    ],
                  ],
                ),
              ),
              Text(
                formatRupiah.format(subtotal),
                style: productPriceStyle,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummary(
      TransactionModel transaction, NumberFormat formatRupiah) {
    return Column(
      children: [
        _buildSummaryRow('Total Items:', '${transaction.totalItems}'),
        smallSpacing,
        _buildSummaryRow(
            'Total Harga:', formatRupiah.format(transaction.totalAmount)),
        smallSpacing,
        _buildSummaryRow(
            'Jumlah Bayar:', formatRupiah.format(transaction.paidAmount)),
        smallSpacing,
        _buildSummaryRow(
          'Kembalian:',
          formatRupiah.format(transaction.changeAmount),
          isTotal: true,
        ),
      ],
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isTotal ? summaryTotalLabelStyle : summaryLabelStyle,
        ),
        Text(
          value,
          style: isTotal ? summaryTotalValueStyle : summaryValueStyle,
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return const Center(
      child: Text(
        'Terima kasih atas kunjungannya.\nBarang yang dibeli tidak dapat dikembalikan.',
        textAlign: TextAlign.center,
        style: footerStyle,
      ),
    );
  }

  Widget _buildHomeButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _backToHome,
        style: primaryButtonStyle,
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.home),
            smallHorizontalSpacing,
            Text(
              'Kembali ke Beranda',
              style: buttonTextStyle,
            ),
          ],
        ),
      ),
    );
  }
}
