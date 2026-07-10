// history/transaction_history_page.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/services/database_helper.dart';
import '../../../core/services/session_manager.dart';
import '../../../data/models/transaction_model.dart';
import '../receipt/receipt_view_page.dart';

// =====================================
// TRANSACTION HISTORY STYLES CLASS
// =====================================
class TransactionHistoryStyles {
  // Colors
  static const Color backgroundColor = Colors.grey;
  static const Color appBarColor = Colors.black;
  static const Color appBarForegroundColor = Colors.white;
  static const Color cardColor = Colors.white;
  static const Color filterBackgroundColor = Colors.white;
  static const Color primaryTextColor = Colors.black;
  static const Color secondaryTextColor = Colors.grey;
  static const Color successColor = Colors.green;
  static const Color pendingColor = Colors.orange;
  static const Color errorColor = Colors.red;
  static const Color blueColor = Colors.blue;

  // Text Styles
  static const TextStyle appBarTextStyle = TextStyle(
    color: appBarForegroundColor,
    fontSize: 20,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle filterLabelStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: primaryTextColor,
  );

  static TextStyle filterChipLabelStyle(bool isSelected) => TextStyle(
        color: isSelected ? Colors.white : primaryTextColor,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
      );

  static const TextStyle loadingTextStyle = TextStyle(
    fontSize: 16,
    color: secondaryTextColor,
  );

  static const TextStyle emptyStateTitleStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle emptyStateDescriptionStyle = TextStyle(
    fontSize: 14,
  );

  static const TextStyle transactionIdStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: primaryTextColor,
  );

  static const TextStyle statusTextStyle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle dateStyle = TextStyle(
    fontSize: 14,
  );

  static const TextStyle timeStyle = TextStyle(
    fontSize: 12,
  );

  static const TextStyle amountStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: successColor,
  );

  static const TextStyle itemCountStyle = TextStyle(
    fontSize: 12,
  );

  static const TextStyle summaryLabelStyle = TextStyle(
    fontSize: 12,
  );

  static const TextStyle summaryValueStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle summaryLabelLargeStyle = TextStyle(
    fontSize: 14,
  );

  static const TextStyle summaryValueLargeStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  // Decorations
  static const BoxDecoration filterChipDecoration = BoxDecoration(
    color: Colors.grey,
    borderRadius: BorderRadius.all(Radius.circular(20)),
  );

  static const BoxDecoration selectedFilterChipDecoration = BoxDecoration(
    color: primaryTextColor,
    borderRadius: BorderRadius.all(Radius.circular(20)),
  );

  static const BoxDecoration cardDecoration = BoxDecoration(
    color: cardColor,
    borderRadius: BorderRadius.all(Radius.circular(10)),
    boxShadow: [
      BoxShadow(
        color: Colors.black12,
        blurRadius: 4,
        offset: Offset(0, 2),
      ),
    ],
  );

  static BoxDecoration statusBadgeDecoration(Color color) => BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      );

  static BoxDecoration summaryItemDecoration(Color color) => BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: const BorderRadius.all(Radius.circular(8)),
      );

  // Paddings and Margins
  static const EdgeInsets appBarPadding = EdgeInsets.all(0);
  static const EdgeInsets filterSectionPadding = EdgeInsets.all(16);
  static const EdgeInsets filterChipPadding = EdgeInsets.only(right: 8);
  static const EdgeInsets statusBadgePadding =
      EdgeInsets.symmetric(horizontal: 8, vertical: 4);
  static const EdgeInsets cardPadding = EdgeInsets.all(16);
  static const EdgeInsets cardMargin = EdgeInsets.only(bottom: 12);
  static const EdgeInsets listViewPadding = EdgeInsets.all(16);
  static const EdgeInsets summarySectionPadding = EdgeInsets.all(16);
  static const EdgeInsets summaryItemPadding = EdgeInsets.all(12);

  // Sizes
  static const double appBarElevation = 0;
  static const double cardElevation = 2;
  static const double emptyStateIconSize = 80;
  static const double summaryIconSize = 20;
  static const double summaryIconSizeLarge = 24;

  // Spacing
  static const SizedBox smallVerticalSpacing = SizedBox(height: 4);
  static const SizedBox mediumVerticalSpacing = SizedBox(height: 8);
  static const SizedBox largeVerticalSpacing = SizedBox(height: 16);
  static const SizedBox smallHorizontalSpacing = SizedBox(width: 8);
  static const SizedBox mediumHorizontalSpacing = SizedBox(width: 12);
  static const SizedBox largeHorizontalSpacing = SizedBox(width: 16);

  // Border Radius
  static const BorderRadius cardBorderRadius =
      BorderRadius.all(Radius.circular(10));
  static const BorderRadius filterChipBorderRadius =
      BorderRadius.all(Radius.circular(20));
  static const BorderRadius statusBadgeBorderRadius =
      BorderRadius.all(Radius.circular(12));
  static const BorderRadius summaryItemBorderRadius =
      BorderRadius.all(Radius.circular(8));

  // Helper Methods
  static Color getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'completed':
      case 'selesai':
        return successColor;
      case 'pending':
      case 'menunggu':
        return pendingColor;
      case 'cancelled':
      case 'dibatalkan':
      case 'error':
        return errorColor;
      default:
        return successColor;
    }
  }

  static String getStatusText(String? status) {
    switch (status?.toLowerCase()) {
      case 'completed':
        return 'Selesai';
      case 'pending':
        return 'Menunggu';
      case 'cancelled':
        return 'Dibatalkan';
      case 'error':
        return 'Error';
      case 'selesai':
      case 'menunggu':
      case 'dibatalkan':
        return status!;
      default:
        return 'Selesai';
    }
  }

  static Color getEmptyStateTextColor(BuildContext context) {
    return Colors.grey[600] ?? secondaryTextColor;
  }

  static Color getEmptyStateDescriptionColor(BuildContext context) {
    return Colors.grey[500] ?? secondaryTextColor;
  }

  static Color getEmptyStateIconColor(BuildContext context) {
    return Colors.grey[400] ?? secondaryTextColor;
  }

  static Color getDateTextColor(BuildContext context) {
    return Colors.grey[600] ?? secondaryTextColor;
  }

  static Color getTimeTextColor(BuildContext context) {
    return Colors.grey[500] ?? secondaryTextColor;
  }

  static Color getItemCountTextColor(BuildContext context) {
    return Colors.grey[500] ?? secondaryTextColor;
  }

  static Color getSummaryLabelColor(BuildContext context) {
    return Colors.grey[600] ?? secondaryTextColor;
  }
}

// =====================================
// TRANSACTION HISTORY PAGE CLASS
// =====================================
class TransactionHistoryPage extends StatefulWidget {
  const TransactionHistoryPage({super.key});

  @override
  State<TransactionHistoryPage> createState() => _TransactionHistoryPageState();
}

class _TransactionHistoryPageState extends State<TransactionHistoryPage> {
  // Services
  final DatabaseHelper _databaseHelper = DatabaseHelper();
  final SessionManager _sessionManager = SessionManager();

  // State Variables
  List<TransactionModel> _transactions = [];
  List<TransactionModel> _filteredTransactions = [];
  bool _isLoading = true;
  String _selectedFilter = 'Semua';
  final List<String> _filterOptions = [
    'Semua',
    'Hari Ini',
    'Minggu Ini',
    'Bulan Ini'
  ];

  @override
  void initState() {
    super.initState();
    _loadTransactionHistory();
  }

  // =====================================
  // DATA LOADING METHODS
  // =====================================
  Future<void> _loadTransactionHistory() async {
    if (!mounted) return;

    setState(() => _isLoading = true);

    try {
      final userId = await _sessionManager.getUserId();
      if (userId != null) {
        List<TransactionModel> transactions =
            await _databaseHelper.getUserTransactionsAsModels(userId);

        // Sort by date (newest first)
        transactions.sort((a, b) => b.createdAt.compareTo(a.createdAt));

        if (mounted) {
          setState(() {
            _transactions = transactions;
            _applyFilter();
            _isLoading = false;
          });
        }
      } else {
        throw Exception('User ID tidak ditemukan');
      }
    } catch (e) {
      print('Error loading transactions: $e');
      if (mounted) {
        setState(() => _isLoading = false);
        _showErrorSnackBar('Gagal memuat riwayat: $e');
      }
    }
  }

  // =====================================
  // FILTERING METHODS
  // =====================================
  void _applyFilter() {
    DateTime now = DateTime.now();
    List<TransactionModel> filtered;

    switch (_selectedFilter) {
      case 'Hari Ini':
        filtered = _transactions.where((transaction) {
          return _isSameDay(transaction.createdAt, now);
        }).toList();
        break;

      case 'Minggu Ini':
        DateTime startOfWeek = _getStartOfWeek(now);
        DateTime endOfWeek = startOfWeek.add(const Duration(days: 7));
        filtered = _transactions.where((transaction) {
          return transaction.createdAt
                  .isAfter(startOfWeek.subtract(const Duration(seconds: 1))) &&
              transaction.createdAt.isBefore(endOfWeek);
        }).toList();
        break;

      case 'Bulan Ini':
        filtered = _transactions.where((transaction) {
          return transaction.createdAt.year == now.year &&
              transaction.createdAt.month == now.month;
        }).toList();
        break;

      default:
        filtered = _transactions;
    }

    setState(() {
      _filteredTransactions = filtered;
    });
  }

  // =====================================
  // HELPER METHODS
  // =====================================
  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  DateTime _getStartOfWeek(DateTime date) {
    return date.subtract(Duration(days: date.weekday - 1));
  }

  String _getTransactionDisplayId(TransactionModel transaction) {
    return 'TRX${transaction.createdAt.year}${(transaction.id ?? 0).toString().padLeft(4, '0')}';
  }

  // =====================================
  // NAVIGATION METHODS
  // =====================================
  void _navigateToReceipt(TransactionModel transaction) {
    if (transaction.id != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ReceiptViewPage(
            transactionId: transaction.id!,
          ),
        ),
      );
    } else {
      _showErrorSnackBar('ID transaksi tidak valid');
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: TransactionHistoryStyles.errorColor,
      ),
    );
  }

  // =====================================
  // UI BUILDING METHODS
  // =====================================
  @override
  Widget build(BuildContext context) {
    final formatRupiah = NumberFormat.simpleCurrency(locale: 'id_ID');

    return Scaffold(
      backgroundColor: TransactionHistoryStyles.backgroundColor,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildFilterSection(),
          _buildTransactionList(formatRupiah),
          if (!_isLoading && _filteredTransactions.isNotEmpty)
            _buildSummarySection(formatRupiah),
        ],
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: const Text('Riwayat Transaksi'),
      backgroundColor: TransactionHistoryStyles.appBarColor,
      foregroundColor: TransactionHistoryStyles.appBarForegroundColor,
      elevation: TransactionHistoryStyles.appBarElevation,
      actions: [
        IconButton(
          icon: const Icon(Icons.refresh),
          onPressed: _loadTransactionHistory,
          tooltip: 'Refresh',
        ),
      ],
    );
  }

  Widget _buildFilterSection() {
    return Container(
      color: TransactionHistoryStyles.filterBackgroundColor,
      padding: TransactionHistoryStyles.filterSectionPadding,
      child: Row(
        children: [
          const Text(
            'Filter: ',
            style: TransactionHistoryStyles.filterLabelStyle,
          ),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _filterOptions.map((filter) {
                  bool isSelected = _selectedFilter == filter;
                  return Padding(
                    padding: TransactionHistoryStyles.filterChipPadding,
                    child: FilterChip(
                      label: Text(filter),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          _selectedFilter = filter;
                        });
                        _applyFilter();
                      },
                      backgroundColor: Colors.grey[100],
                      selectedColor: TransactionHistoryStyles.primaryTextColor,
                      checkmarkColor: Colors.white,
                      labelStyle: TransactionHistoryStyles.filterChipLabelStyle(
                          isSelected),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionList(NumberFormat formatRupiah) {
    return Expanded(
      child: _isLoading
          ? _buildLoadingState()
          : _filteredTransactions.isEmpty
              ? _buildEmptyState()
              : RefreshIndicator(
                  onRefresh: _loadTransactionHistory,
                  child: ListView.builder(
                    padding: TransactionHistoryStyles.listViewPadding,
                    itemCount: _filteredTransactions.length,
                    itemBuilder: (context, index) {
                      final transaction = _filteredTransactions[index];
                      return _buildTransactionCard(transaction, formatRupiah);
                    },
                  ),
                ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          TransactionHistoryStyles.largeVerticalSpacing,
          Text(
            'Memuat riwayat transaksi...',
            style: TransactionHistoryStyles.loadingTextStyle,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    String message;
    String description;

    switch (_selectedFilter) {
      case 'Hari Ini':
        message = 'Belum ada transaksi hari ini';
        description = 'Transaksi hari ini akan muncul di sini';
        break;
      case 'Minggu Ini':
        message = 'Belum ada transaksi minggu ini';
        description = 'Transaksi minggu ini akan muncul di sini';
        break;
      case 'Bulan Ini':
        message = 'Belum ada transaksi bulan ini';
        description = 'Transaksi bulan ini akan muncul di sini';
        break;
      default:
        message = 'Belum ada transaksi';
        description = 'Transaksi Anda akan muncul di sini';
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: TransactionHistoryStyles.emptyStateIconSize,
            color: TransactionHistoryStyles.getEmptyStateIconColor(context),
          ),
          TransactionHistoryStyles.largeVerticalSpacing,
          Text(
            message,
            style: TransactionHistoryStyles.emptyStateTitleStyle.copyWith(
              color: TransactionHistoryStyles.getEmptyStateTextColor(context),
            ),
          ),
          TransactionHistoryStyles.mediumVerticalSpacing,
          Text(
            description,
            style: TransactionHistoryStyles.emptyStateDescriptionStyle.copyWith(
              color: TransactionHistoryStyles.getEmptyStateDescriptionColor(
                  context),
            ),
          ),
          if (_selectedFilter != 'Semua') ...[
            TransactionHistoryStyles.largeVerticalSpacing,
            TextButton(
              onPressed: () {
                setState(() {
                  _selectedFilter = 'Semua';
                });
                _applyFilter();
              },
              child: const Text('Lihat Semua Transaksi'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTransactionCard(
      TransactionModel transaction, NumberFormat formatRupiah) {
    final displayId = _getTransactionDisplayId(transaction);
    final statusColor =
        TransactionHistoryStyles.getStatusColor(transaction.status);
    final statusText =
        TransactionHistoryStyles.getStatusText(transaction.status);

    return Card(
      margin: TransactionHistoryStyles.cardMargin,
      elevation: TransactionHistoryStyles.cardElevation,
      shape: const RoundedRectangleBorder(
        borderRadius: TransactionHistoryStyles.cardBorderRadius,
      ),
      child: InkWell(
        onTap: () => _navigateToReceipt(transaction),
        borderRadius: TransactionHistoryStyles.cardBorderRadius,
        child: Padding(
          padding: TransactionHistoryStyles.cardPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTransactionHeader(displayId, statusText, statusColor),
              TransactionHistoryStyles.mediumVerticalSpacing,
              _buildTransactionDetails(transaction, formatRupiah),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTransactionHeader(
      String displayId, String statusText, Color statusColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          displayId,
          style: TransactionHistoryStyles.transactionIdStyle,
        ),
        Container(
          padding: TransactionHistoryStyles.statusBadgePadding,
          decoration:
              TransactionHistoryStyles.statusBadgeDecoration(statusColor),
          child: Text(
            statusText,
            style: TransactionHistoryStyles.statusTextStyle.copyWith(
              color: statusColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionDetails(
      TransactionModel transaction, NumberFormat formatRupiah) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              DateFormat('dd/MM/yyyy').format(transaction.createdAt),
              style: TransactionHistoryStyles.dateStyle.copyWith(
                color: TransactionHistoryStyles.getDateTextColor(context),
              ),
            ),
            TransactionHistoryStyles.smallVerticalSpacing,
            Text(
              DateFormat('HH:mm').format(transaction.createdAt),
              style: TransactionHistoryStyles.timeStyle.copyWith(
                color: TransactionHistoryStyles.getTimeTextColor(context),
              ),
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              formatRupiah.format(transaction.totalAmount),
              style: TransactionHistoryStyles.amountStyle,
            ),
            TransactionHistoryStyles.smallVerticalSpacing,
            Text(
              '${transaction.totalItems} items',
              style: TransactionHistoryStyles.itemCountStyle.copyWith(
                color: TransactionHistoryStyles.getItemCountTextColor(context),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSummarySection(NumberFormat formatRupiah) {
    double totalAmount = _filteredTransactions.fold(
        0.0, (sum, transaction) => sum + transaction.totalAmount);
    int totalTransactions = _filteredTransactions.length;
    int totalItems = _filteredTransactions.fold(
        0, (sum, transaction) => sum + transaction.totalItems);

    return Container(
      color: TransactionHistoryStyles.cardColor,
      padding: TransactionHistoryStyles.summarySectionPadding,
      child: Column(
        children: [
          const Divider(height: 1),
          TransactionHistoryStyles.largeVerticalSpacing,
          Row(
            children: [
              Expanded(
                child: _buildSummaryItem(
                  'Total Transaksi',
                  '$totalTransactions',
                  Icons.receipt_long,
                  TransactionHistoryStyles.blueColor,
                ),
              ),
              TransactionHistoryStyles.largeHorizontalSpacing,
              Expanded(
                child: _buildSummaryItem(
                  'Total Items',
                  '$totalItems',
                  Icons.shopping_cart,
                  TransactionHistoryStyles.pendingColor,
                ),
              ),
            ],
          ),
          TransactionHistoryStyles.largeVerticalSpacing,
          _buildSummaryItem(
            'Total Penjualan $_selectedFilter',
            formatRupiah.format(totalAmount),
            Icons.monetization_on,
            TransactionHistoryStyles.successColor,
            isLarge: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(
    String label,
    String value,
    IconData icon,
    Color color, {
    bool isLarge = false,
  }) {
    return Container(
      padding: TransactionHistoryStyles.summaryItemPadding,
      decoration: TransactionHistoryStyles.summaryItemDecoration(color),
      child: Row(
        children: [
          Icon(
            icon,
            color: color,
            size: isLarge
                ? TransactionHistoryStyles.summaryIconSizeLarge
                : TransactionHistoryStyles.summaryIconSize,
          ),
          TransactionHistoryStyles.mediumHorizontalSpacing,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: (isLarge
                          ? TransactionHistoryStyles.summaryLabelLargeStyle
                          : TransactionHistoryStyles.summaryLabelStyle)
                      .copyWith(
                    color:
                        TransactionHistoryStyles.getSummaryLabelColor(context),
                  ),
                ),
                TransactionHistoryStyles.smallVerticalSpacing,
                Text(
                  value,
                  style: (isLarge
                          ? TransactionHistoryStyles.summaryValueLargeStyle
                          : TransactionHistoryStyles.summaryValueStyle)
                      .copyWith(
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
