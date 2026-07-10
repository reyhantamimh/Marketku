import 'package:flutter/material.dart';
import '../checkout/checkout_page.dart';
import '../../../core/services/session_manager.dart';
import '../../../core/services/database_helper.dart';
import 'manage_products_page.dart';
import 'add_product_page.dart';

// Import your separated components
import '../../widgets/cashier_widgets/cashier_header_widget.dart';
import '../../widgets/cashier_widgets/search_bar_widget.dart';
import '../../widgets/cashier_widgets/empty_state_widget.dart';
import '../../widgets/cashier_widgets/product_item_widget.dart';
import '../../widgets/cashier_widgets/checkout_button_widget.dart';
import '../../styles/cashier_styles.dart';

class CashierPage extends StatefulWidget {
  const CashierPage({super.key});

  @override
  State<CashierPage> createState() => _CashierPageState();
}

class _CashierPageState extends State<CashierPage> {
  // === SERVICES ===
  final SessionManager _sessionManager = SessionManager();
  final DatabaseHelper _databaseHelper = DatabaseHelper();
  final TextEditingController _searchController = TextEditingController();

  // === STATE VARIABLES ===
  bool _isAdmin = false;
  bool _isLoading = true;

  // === PRODUCT DATA ===
  List<Map<String, dynamic>> _products = [];
  List<Map<String, dynamic>> _filteredProducts = [];

  // === CART STATE ===
  int _totalItems = 0;
  int _totalPrice = 0;

  // === FORMATTERS ===

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
    _initializePage();
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  // === INITIALIZATION ===
  Future<void> _initializePage() async {
    await _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    setState(() => _isLoading = true);

    try {
      await Future.wait([
        _loadAdminStatus(),
        _loadProducts(),
      ]);
    } catch (e) {
      debugPrint('Error loading initial data: $e');
      _showErrorSnackBar('Failed to load data: $e');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _loadAdminStatus() async {
    try {
      final isAdmin = await _sessionManager.isCurrentUserAdmin();
      if (mounted) {
        setState(() => _isAdmin = isAdmin);
      }
    } catch (e) {
      debugPrint('Error checking admin status: $e');
      // Don't show error for admin check - continue with non-admin
    }
  }

  Future<void> _loadProducts() async {
    try {
      final productModels = await _databaseHelper.getAllProducts();
      if (mounted) {
        setState(() {
          _products = _mapProductsFromModel(productModels);
          _filteredProducts = List.from(_products);
          _recalculateTotals();
        });
      }
    } catch (e) {
      debugPrint('Error loading products: $e');
      throw Exception('Failed to load products');
    }
  }

  // Update method _mapProductsFromModel di cashier_page.dart
  List<Map<String, dynamic>> _mapProductsFromModel(
      List<dynamic> productModels) {
    return productModels
        .map((product) => {
              'id': product.id,
              'name': product.name,
              'price': product.price,
              'stock': product.stock,
              'image': product.image ?? 'assets/images/default_product.png',
              'quantity': 0,
              'discount': product.discount,
              'hasDiscount': product.hasDiscount,
              'discountedPrice': product.discountedPrice,
              'created_at':
                  product.createdAt.toIso8601String(), // Tambahkan ini
            })
        .toList();
  }

  // === SEARCH FUNCTIONALITY ===
  void _onSearchChanged() {
    final query = _searchController.text;
    _filterProducts(query);
  }

  void _filterProducts(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredProducts = List.from(_products);
      } else {
        _filteredProducts = _products
            .where((product) => _matchesSearchQuery(product, query))
            .map((product) => Map<String, dynamic>.from(product))
            .toList();
      }
    });
  }

  bool _matchesSearchQuery(Map<String, dynamic> product, String query) {
    final productName = product['name'].toString().toLowerCase();
    final searchQuery = query.toLowerCase();
    return productName.contains(searchQuery);
  }

  void _clearSearch() {
    _searchController.clear();
  }

  // === CART MANAGEMENT ===
  void _recalculateTotals() {
    int totalItems = 0;
    int totalPrice = 0;

    for (final product in _products) {
      final int quantity = product['quantity'] ?? 0;
      totalItems += quantity;

      final int priceToUse = product['hasDiscount'] == true
          ? product['discountedPrice'] as int
          : product['price'] as int;

      totalPrice += quantity * priceToUse;
    }

    setState(() {
      _totalItems = totalItems;
      _totalPrice = totalPrice;
    });
  }

  void _resetCart() {
    setState(() {
      for (final product in _products) {
        product['quantity'] = 0;
      }
      _totalItems = 0;
      _totalPrice = 0;
      _searchController.clear();
      _filteredProducts = List.from(_products);
    });
  }

  void _updateProductQuantity(int productId, int change) {
    final productIndex = _findProductIndex(productId);
    if (productIndex == -1) return;

    final product = _products[productIndex];
    final currentQuantity = product['quantity'] ?? 0;
    final newQuantity = currentQuantity + change;
    final maxStock = product['stock'];

    if (_isValidQuantityChange(newQuantity, maxStock)) {
      setState(() {
        _products[productIndex]['quantity'] = newQuantity;
        _updateFilteredProductQuantity(productId, newQuantity);
        _recalculateTotals();
      });
    } else if (newQuantity > maxStock) {
      _showWarningSnackBar("Stok tersedia: $maxStock");
    }
  }

  int _findProductIndex(int productId) {
    return _products.indexWhere((product) => product['id'] == productId);
  }

  bool _isValidQuantityChange(int newQuantity, int maxStock) {
    return newQuantity >= 0 && newQuantity <= maxStock;
  }

  void _updateFilteredProductQuantity(int productId, int newQuantity) {
    final filteredIndex =
        _filteredProducts.indexWhere((product) => product['id'] == productId);
    if (filteredIndex != -1) {
      _filteredProducts[filteredIndex]['quantity'] = newQuantity;
    }
  }

  // === NAVIGATION ===
  Future<void> _navigateToAddProduct() async {
    if (!_checkAdminAccess()) return;

    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddProductPage()),
    );

    if (result == true) {
      await _loadProducts();
    }
  }

  Future<void> _navigateToManageProducts() async {
    if (!_checkAdminAccess()) return;

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ManageProductsPage()),
    ).then((_) => _loadProducts());
  }

  void _handleCheckout() {
    if (_totalItems == 0) {
      _showEmptyCartDialog();
      return;
    }

    final purchasedProducts = _getCartItems();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CheckoutPage(
          purchasedProducts: purchasedProducts,
          totalHarga: _totalPrice,
        ),
      ),
    ).then((_) {
      _resetCart();
      _loadProducts();
    });
  }

  List<Map<String, dynamic>> _getCartItems() {
    return _products
        .where((product) => (product['quantity'] ?? 0) > 0)
        .map((product) => Map<String, dynamic>.from(product))
        .toList();
  }

  // === ACCESS CONTROL ===
  bool _checkAdminAccess() {
    if (!_isAdmin) {
      _showAccessDeniedDialog();
      return false;
    }
    return true;
  }

  // === DIALOGS ===
  void _showAccessDeniedDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(CashierStyles.warningIcon,
                color: CashierStyles.warningIconColor),
            CashierStyles.headerHorizontalSpacing,
            Text('Akses Ditolak', style: CashierStyles.warningTitleStyle),
          ],
        ),
        content: const Text(
          'Hanya admin yang dapat mengakses fitur ini. '
          'Silakan login sebagai admin terlebih dahulu.',
          style: CashierStyles.dialogBodyStyle,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showEmptyCartDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Keranjang Kosong',
            style: CashierStyles.warningTitleStyle),
        content: const Text(
          'Silakan tambahkan produk ke keranjang sebelum melanjutkan ke checkout.',
          style: CashierStyles.dialogBodyStyle,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  // === SNACKBARS ===
  void _showErrorSnackBar(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: CashierStyles.snackBarErrorColor,
        duration: CashierStyles.snackBarDuration,
      ),
    );
  }

  void _showWarningSnackBar(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: CashierStyles.snackBarWarningColor,
        duration: CashierStyles.snackBarDuration,
      ),
    );
  }

  // === BUILD METHODS ===
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isLoading ? _buildLoadingState() : _buildMainContent(),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildMainContent() {
    return Stack(
      children: [
        _buildScrollableContent(),
        _buildCheckoutButton(),
      ],
    );
  }

  Widget _buildScrollableContent() {
    return Padding(
      padding: CashierStyles.topPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          CashierStyles.defaultVerticalSpacing,
          _buildSearchBar(),
          CashierStyles.defaultVerticalSpacing,
          _buildEmptyState(),
          _buildProductList(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return CashierHeaderWidget(
      isAdmin: _isAdmin,
      onAddProduct: _navigateToAddProduct,
      onManageProducts: _navigateToManageProducts,
    );
  }

  Widget _buildSearchBar() {
    return SearchBarWidget(
      controller: _searchController,
      onClear: _clearSearch,
    );
  }

  Widget _buildEmptyState() {
    return EmptyStateWidget(
      hasFilteredProducts: _filteredProducts.isNotEmpty,
      hasSearchText: _searchController.text.isNotEmpty,
      hasProducts: _products.isNotEmpty,
      isAdmin: _isAdmin,
    );
  }

  Widget _buildProductList() {
    return Expanded(
      child: ListView.separated(
        padding: CashierStyles.bottomOnlyPadding,
        separatorBuilder: (context, index) =>
            CashierStyles.listItemVerticalSpacing,
        itemCount: _filteredProducts.length,
        itemBuilder: _buildProductItem,
      ),
    );
  }

  Widget _buildProductItem(BuildContext context, int index) {
    final product = _filteredProducts[index];
    return ProductItemWidget(
      product: product,
      onQuantityUpdate: _updateProductQuantity,
    );
  }

  Widget _buildCheckoutButton() {
    return CheckoutButtonWidget(
      totalItem: _totalItems,
      totalHarga: _totalPrice,
      onCheckout: _handleCheckout,
    );
  }
}
