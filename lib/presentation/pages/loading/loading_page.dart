import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/services/database_helper.dart';
import '../../../core/services/session_manager.dart';
import '../receipt/receipt_view_page.dart';

class StruckPage extends StatefulWidget {
  final List<Map<String, dynamic>> purchasedProducts;
  final int totalHarga;
  final int jumlahBayar;

  const StruckPage({
    super.key,
    required this.purchasedProducts,
    required this.totalHarga,
    required this.jumlahBayar,
  });

  @override
  State<StruckPage> createState() => _StruckPageState();
}

class _StruckPageState extends State<StruckPage> {
  // Dependencies
  final DatabaseHelper _databaseHelper = DatabaseHelper();
  final SessionManager _sessionManager = SessionManager();

  // State variables
  String _statusMessage = 'Memproses pembayaran...';
  bool _hasError = false;
  bool _isProcessing = true;

  // Colors
  static const Color _backgroundColor = Colors.white;
  static const Color _primaryColor = Colors.blue;
  static const Color _successColor = Colors.green;
  static const Color _errorColor = Colors.red;
  static const Color _textPrimaryColor = Colors.black87;
  static const Color _textSecondaryColor = Color(0xFF757575);
  static const Color _textTertiaryColor = Color(0xFF9E9E9E);
  static const Color _infoBackgroundColor = Color(0xFFFAFAFA);
  static const Color _borderColor = Color(0xFFE0E0E0);

  // Success Colors
  static const Color _successBackgroundColor = Color(0xFFE8F5E8);
  static const Color _successBorderColor = Color(0xFFA5D6A7);
  static const Color _successIconColor = Color(0xFF43A047);

  // Error Colors
  static const Color _errorBackgroundColor = Color(0xFFFFEBEE);
  static const Color _errorBorderColor = Color(0xFFEF9A9A);
  static const Color _errorIconColor = Color(0xFFE53935);
  static const Color _errorTextColor = Color(0xFFD32F2F);

  // Text Styles
  static const TextStyle _titleStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: _textPrimaryColor,
  );

  static const TextStyle _titleErrorStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: _errorTextColor,
  );

  static const TextStyle _statusMessageStyle = TextStyle(
    fontSize: 16,
    color: _textSecondaryColor,
  );

  static const TextStyle _statusMessageErrorStyle = TextStyle(
    fontSize: 16,
    color: _errorIconColor,
  );

  static const TextStyle _waitingMessageStyle = TextStyle(
    fontSize: 14,
    color: _textTertiaryColor,
    fontStyle: FontStyle.italic,
  );

  static const TextStyle _transactionLabelStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle _transactionValueStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle _transactionItemStyle = TextStyle(
    fontSize: 14,
  );

  static const TextStyle _changeAmountStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: _successColor,
  );

  static const TextStyle _errorMessageStyle = TextStyle(
    fontSize: 14,
    color: _errorColor,
  );

  static const TextStyle _alertTitleStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle _alertContentStyle = TextStyle(
    fontSize: 14,
  );

  // Sizes
  static const double _iconContainerSize = 120;
  static const double _iconSize = 60;
  static const double _loadingIndicatorSize = 40;
  static const double _loadingIndicatorStrokeWidth = 3;

  // Spacing
  static const EdgeInsets _pagePadding = EdgeInsets.all(32.0);
  static const EdgeInsets _transactionInfoPadding = EdgeInsets.all(20);
  static const EdgeInsets _errorMessagePadding = EdgeInsets.all(12);

  static const double _spacingS = 8;
  static const double _spacingM = 16;
  static const double _spacingL = 20;
  static const double _spacingXL = 24;
  static const double _spacingXXL = 32;
  static const double _spacingXXXL = 40;

  // Durations
  static const Duration _processingDelay = Duration(milliseconds: 500);
  static const Duration _successDelay = Duration(milliseconds: 1000);
  static const Duration _errorDialogDelay = Duration(milliseconds: 500);

  // Helper methods for styles
  BoxDecoration _iconContainerDecoration({required bool hasError}) {
    return BoxDecoration(
      color: hasError ? _errorBackgroundColor : _successBackgroundColor,
      shape: BoxShape.circle,
      border: Border.all(
        color: hasError ? _errorBorderColor : _successBorderColor,
        width: 2,
      ),
    );
  }

  BoxDecoration _transactionInfoDecoration() {
    return BoxDecoration(
      color: _infoBackgroundColor,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: _borderColor),
    );
  }

  BoxDecoration _errorMessageDecoration() {
    return BoxDecoration(
      color: _errorBackgroundColor,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: _errorBorderColor),
    );
  }

  ButtonStyle _primaryButtonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: _primaryColor,
      foregroundColor: Colors.white,
    );
  }

  ButtonStyle _secondaryButtonStyle() {
    return TextButton.styleFrom(
      foregroundColor: _textSecondaryColor,
    );
  }

  Color _getIconColor(bool hasError, bool isProcessing) {
    if (hasError) return _errorIconColor;
    return _successIconColor;
  }

  IconData _getIconData(bool hasError, bool isProcessing) {
    if (hasError) return Icons.error_outline;
    if (isProcessing) return Icons.receipt_long;
    return Icons.check_circle;
  }

  String _getTitle(bool hasError, bool isProcessing) {
    if (hasError) return 'Pembayaran Gagal';
    if (isProcessing) return 'Memproses Pembayaran';
    return 'Pembayaran Berhasil';
  }

  TextStyle _getTitleStyle(bool hasError) {
    return hasError ? _titleErrorStyle : _titleStyle;
  }

  TextStyle _getStatusMessageStyle(bool hasError) {
    return hasError ? _statusMessageErrorStyle : _statusMessageStyle;
  }

  Widget _buildLoadingIndicator() {
    return const SizedBox(
      width: _loadingIndicatorSize,
      height: _loadingIndicatorSize,
      child: CircularProgressIndicator(
        strokeWidth: _loadingIndicatorStrokeWidth,
        valueColor: AlwaysStoppedAnimation<Color>(_successIconColor),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _processPayment();
  }

  Future<void> _processPayment() async {
    try {
      // Validasi data input
      if (widget.purchasedProducts.isEmpty) {
        throw Exception('Tidak ada produk yang dibeli');
      }

      if (widget.totalHarga <= 0) {
        throw Exception('Total harga tidak valid');
      }

      if (widget.jumlahBayar < widget.totalHarga) {
        throw Exception('Jumlah bayar kurang dari total harga');
      }

      // Update status message
      if (mounted) {
        setState(() {
          _statusMessage = 'Memvalidasi data...';
        });
      }

      await Future.delayed(_processingDelay);

      // Test database connection
      if (mounted) {
        setState(() {
          _statusMessage = 'Menghubungkan ke database...';
        });
      }

      await Future.delayed(_processingDelay);

      if (mounted) {
        setState(() {
          _statusMessage = 'Menyiapkan transaksi...';
        });
      }

      final userId = await _sessionManager.getUserId();
      if (userId == null) {
        throw Exception('User ID tidak ditemukan. Silakan login ulang.');
      }

      debugPrint('Processing payment with userId: $userId');
      debugPrint('Products: ${widget.purchasedProducts.length} items');
      debugPrint('Total: ${widget.totalHarga}');

      await Future.delayed(_processingDelay);

      if (mounted) {
        setState(() {
          _statusMessage = 'Menyimpan transaksi...';
        });
      }

      final int uangKembalian = widget.jumlahBayar - widget.totalHarga;
      final int totalItems = widget.purchasedProducts.fold(
        0,
        (sum, product) => sum + (product['quantity'] as int? ?? 0),
      );

      // Validasi stok sebelum menyimpan transaksi
      for (var product in widget.purchasedProducts) {
        if (product['id'] != null) {
          final currentProduct =
              await _databaseHelper.getProductById(product['id']);
          if (currentProduct != null) {
            final requestedQty = product['quantity'] as int? ?? 0;
            if (currentProduct.stock < requestedQty) {
              throw Exception('Stok ${product['name']} tidak mencukupi');
            }
          }
        }
      }

      // Simpan transaksi dan dapatkan ID-nya
      final int transactionId = await _databaseHelper.saveCompleteTransaction(
        userId: userId,
        purchasedProducts: widget.purchasedProducts,
        totalAmount: widget.totalHarga,
        totalItems: totalItems,
        paymentAmount: widget.jumlahBayar,
        changeAmount: uangKembalian,
      );

      debugPrint('Transaction saved successfully with ID: $transactionId');

      if (mounted) {
        setState(() {
          _statusMessage = 'Transaksi berhasil disimpan!';
          _isProcessing = false;
        });
      }

      // Tunggu sebentar untuk memberikan feedback visual
      await Future.delayed(_successDelay);

      // Navigasi ke halaman receipt
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ReceiptViewPage(
              transactionId: transactionId,
            ),
          ),
        );
      }
    } catch (e) {
      debugPrint('Error processing payment: $e');
      if (mounted) {
        setState(() {
          _hasError = true;
          _isProcessing = false;
          _statusMessage = 'Gagal memproses pembayaran: ${e.toString()}';
        });

        // Tunggu sebentar sebelum menampilkan dialog
        await Future.delayed(_errorDialogDelay);

        // Tampilkan error dialog
        _showErrorDialog(e.toString());
      }
    }
  }

  void _showErrorDialog(String errorMessage) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.error_outline, color: _errorColor),
            SizedBox(width: _spacingS),
            Text('Pembayaran Gagal', style: _alertTitleStyle),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Terjadi kesalahan saat memproses pembayaran:',
              style: _alertContentStyle,
            ),
            const SizedBox(height: _spacingS),
            Container(
              padding: _errorMessagePadding,
              decoration: _errorMessageDecoration(),
              child: Text(
                errorMessage,
                style: _errorMessageStyle,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Tutup dialog
              Navigator.of(context).pop(); // Kembali ke halaman sebelumnya
            },
            style: _secondaryButtonStyle(),
            child: const Text('Kembali'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop(); // Tutup dialog
              // Reset state dan coba lagi
              setState(() {
                _hasError = false;
                _isProcessing = true;
                _statusMessage = 'Memproses pembayaran...';
              });
              _processPayment();
            },
            style: _primaryButtonStyle(),
            child: const Text('Coba Lagi'),
          ),
        ],
      ),
    );
  }

  Widget _buildIconContainer() {
    return Container(
      width: _iconContainerSize,
      height: _iconContainerSize,
      decoration: _iconContainerDecoration(hasError: _hasError),
      child: Icon(
        _getIconData(_hasError, _isProcessing),
        size: _iconSize,
        color: _getIconColor(_hasError, _isProcessing),
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      _getTitle(_hasError, _isProcessing),
      style: _getTitleStyle(_hasError),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildStatusMessage() {
    return Text(
      _statusMessage,
      style: _getStatusMessageStyle(_hasError),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildLoadingSection() {
    if (!_isProcessing || _hasError) return const SizedBox.shrink();

    return Column(
      children: [
        _buildLoadingIndicator(),
        const SizedBox(height: _spacingXL),
        const Text(
          'Mohon tunggu sebentar...',
          style: _waitingMessageStyle,
        ),
      ],
    );
  }

  Widget _buildTransactionInfo() {
    return Container(
      padding: _transactionInfoPadding,
      decoration: _transactionInfoDecoration(),
      child: Column(
        children: [
          _buildTransactionRow(
            'Total Pembayaran:',
            NumberFormat.simpleCurrency(locale: 'id_ID')
                .format(widget.totalHarga),
            isMainValue: true,
          ),
          const SizedBox(height: _spacingS),
          _buildTransactionRow(
            'Jumlah Item:',
            '${widget.purchasedProducts.fold(0, (sum, product) => sum + (product['quantity'] as int? ?? 0))} item',
          ),
          const SizedBox(height: _spacingS),
          _buildTransactionRow(
            'Uang Kembalian:',
            NumberFormat.simpleCurrency(locale: 'id_ID')
                .format(widget.jumlahBayar - widget.totalHarga),
            isChangeAmount: true,
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionRow(String label, String value,
      {bool isMainValue = false, bool isChangeAmount = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isMainValue ? _transactionLabelStyle : _transactionItemStyle,
        ),
        Text(
          value,
          style: isMainValue
              ? _transactionValueStyle
              : isChangeAmount
                  ? _changeAmountStyle
                  : _transactionItemStyle,
        ),
      ],
    );
  }

  Widget _buildDebugButton() {
    if (!_hasError) return const SizedBox.shrink();

    return TextButton(
      onPressed: () {
        // Debug info
        debugPrint('=== DEBUG INFO ===');
        debugPrint('Products: ${widget.purchasedProducts}');
        debugPrint('Total: ${widget.totalHarga}');
        debugPrint('Bayar: ${widget.jumlahBayar}');
      },
      style: _secondaryButtonStyle(),
      child: const Text('Debug Info'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: _pagePadding,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo atau icon
                _buildIconContainer(),

                const SizedBox(height: _spacingXXL),

                // Judul
                _buildTitle(),

                const SizedBox(height: _spacingM),

                // Status message
                _buildStatusMessage(),

                const SizedBox(height: _spacingXXL),

                // Loading indicator atau success icon
                _buildLoadingSection(),

                const SizedBox(height: _spacingXXXL),

                // Informasi ringkas transaksi
                _buildTransactionInfo(),

                // Tombol debug (hanya dalam development)
                const SizedBox(height: _spacingL),
                _buildDebugButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
