import 'package:flutter/material.dart';
import '../../../core/services/database_helper.dart';
import '../../../data/models/product_model.dart';
import '../../styles/manage_products_styles.dart';
import '../../widgets/manage_products_widgets/search_bar_widget.dart';
import '../../widgets/manage_products_widgets/selection_info_widget.dart';
import '../../widgets/manage_products_widgets/empty_state_widget.dart';
import '../../widgets/manage_products_widgets/products_list_widget.dart';
import '../../widgets/manage_products_widgets/edit_product_dialog.dart';
import '../../widgets/manage_products_widgets/delete_confirmation_dialog.dart';
import '../../widgets/manage_products_widgets/delete_floating_button.dart';

class ManageProductsPage extends StatefulWidget {
  const ManageProductsPage({super.key});

  @override
  State<ManageProductsPage> createState() => _ManageProductsPageState();
}

class _ManageProductsPageState extends State<ManageProductsPage> {
  // Core Dependencies
  final DatabaseHelper _databaseHelper = DatabaseHelper();
  final TextEditingController _searchController = TextEditingController();

  // State Variables
  List<ProductModel> _products = [];
  List<ProductModel> _filteredProducts = [];
  Set<int> _selectedProductIds = {};
  bool _isLoading = true;
  bool _isSelectAll = false;
  bool _isSelectionMode = false;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
    _loadProducts();
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  // Data Loading Methods
  Future<void> _loadProducts() async {
    setState(() => _isLoading = true);

    try {
      final products = await _databaseHelper.getAllProducts();
      if (mounted) {
        setState(() {
          _products = products;
          _filteredProducts = List.from(products);
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        _showErrorSnackBar('Error loading products: $e');
      }
    }
  }

  // Search Methods
  void _onSearchChanged() => _filterProducts(_searchController.text);

  void _filterProducts(String query) {
    setState(() {
      _filteredProducts = query.isEmpty
          ? List.from(_products)
          : _products
              .where((product) =>
                  product.name.toLowerCase().contains(query.toLowerCase()))
              .toList();
    });
  }

  // Selection Methods
  void _toggleSelectionMode() {
    setState(() {
      _isSelectionMode = !_isSelectionMode;
      if (!_isSelectionMode) {
        _selectedProductIds.clear();
        _isSelectAll = false;
      }
    });
  }

  void _toggleSelectAll() {
    setState(() {
      _isSelectAll = !_isSelectAll;
      _selectedProductIds = _isSelectAll
          ? Set.from(_filteredProducts.map((p) => p.id!))
          : <int>{};
    });
  }

  void _toggleProductSelection(ProductModel product) {
    setState(() {
      if (_selectedProductIds.contains(product.id)) {
        _selectedProductIds.remove(product.id);
      } else {
        _selectedProductIds.add(product.id!);
      }
      _isSelectAll = _selectedProductIds.length == _filteredProducts.length;
    });
  }

  // Menu Action Handler
  void _handleMenuAction(ProductModel product, String action) {
    switch (action) {
      case 'edit':
        _editProduct(product);
        break;
      case 'delete':
        _deleteSingleProduct(product);
        break;
      case 'view':
        _viewProduct(product);
        break;
      default:
        debugPrint('Unknown menu action: $action');
        break;
    }
  }

  // Product Management Methods
// Replace your _editProduct method with this fixed version
  Future<void> _editProduct(ProductModel product) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => EditProductDialog(
        product: product,
        onCancel: () => Navigator.of(context).pop(),
        onSave: (data) async {
          // Update the product with new data
          final updatedProduct = product.copyWith(
            name: data['name'],
            price: data['price'],
            stock: data['stock'],
            discount: data['discount'],
          );

          // Save to database
          await _databaseHelper.updateProduct(updatedProduct);

          // Reload products to refresh the list
          if (mounted) {
            await _loadProducts();
            _showSuccessSnackBar(
                'Produk "${updatedProduct.name}" berhasil diperbarui');
          }
        },
      ),
    );
  }

  Future<void> _viewProduct(ProductModel product) async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Detail Produk'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nama: ${product.name}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text('Harga: Rp ${product.price}',
                style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text('Stok: ${product.stock}',
                style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text('Diskon: ${product.discount}%',
                style: const TextStyle(fontSize: 16)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  // Delete Methods
  Future<void> _deleteSelectedProducts() async {
    if (_selectedProductIds.isEmpty) {
      _showErrorSnackBar('Pilih produk yang ingin dihapus');
      return;
    }

    final confirmed = await _showDeleteConfirmationDialog(
      selectedCount: _selectedProductIds.length,
    );
    if (!confirmed) return;

    await _performBulkDelete();
  }

  Future<void> _deleteSingleProduct(ProductModel product) async {
    final confirmed = await _showDeleteConfirmationDialog(product: product);
    if (!confirmed) return;

    setState(() => _isLoading = true);

    try {
      await _databaseHelper.deleteProduct(product.id!);
      if (mounted) {
        await _loadProducts();
        _showSuccessSnackBar('Produk "${product.name}" berhasil dihapus');
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        _showErrorSnackBar('Error deleting product: $e');
      }
    }
  }

  Future<void> _performBulkDelete() async {
    setState(() => _isLoading = true);

    try {
      int successCount = 0;
      int failCount = 0;

      for (int productId in _selectedProductIds) {
        try {
          await _databaseHelper.deleteProduct(productId);
          successCount++;
        } catch (e) {
          failCount++;
          debugPrint('Error deleting product $productId: $e');
        }
      }

      if (mounted) {
        setState(() {
          _selectedProductIds.clear();
          _isSelectAll = false;
          _isSelectionMode = false;
        });

        await _loadProducts();

        final message = successCount > 0
            ? '$successCount produk berhasil dihapus${failCount > 0 ? ', $failCount gagal' : ''}'
            : 'Gagal menghapus produk';

        if (successCount > 0) {
          _showSuccessSnackBar(message);
        } else {
          _showErrorSnackBar(message);
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        _showErrorSnackBar('Error deleting products: $e');
      }
    }
  }

  Future<bool> _showDeleteConfirmationDialog({
    ProductModel? product,
    int? selectedCount,
  }) async {
    if (!mounted) return false;

    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => DeleteConfirmationDialog(
        singleProduct: product,
        selectedCount: selectedCount,
        onCancel: () => Navigator.of(context).pop(false),
        onConfirm: () => Navigator.of(context).pop(true),
      ),
    );

    return result ?? false;
  }

  // Notification Methods
  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: ManageProductsStyles.successColor,
        duration: ManageProductsStyles.snackBarDuration,
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: ManageProductsStyles.errorColor,
        duration: ManageProductsStyles.snackBarDuration,
      ),
    );
  }

  // Build Methods
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildBody(),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text('Kelola Produk'),
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      elevation: 0,
      actions: [
        if (_isSelectionMode)
          IconButton(
            onPressed: _toggleSelectAll,
            icon: Icon(
                _isSelectAll ? Icons.check_box : Icons.check_box_outline_blank),
            tooltip: _isSelectAll ? 'Batal Pilih Semua' : 'Pilih Semua',
          ),
        IconButton(
          onPressed: _toggleSelectionMode,
          icon: Icon(_isSelectionMode ? Icons.close : Icons.checklist),
          tooltip: _isSelectionMode ? 'Batal' : 'Pilih Multiple',
        ),
      ],
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      children: [
        SearchBarWidget(
          controller: _searchController,
          onClear: () => _searchController.clear(),
        ),
        if (_isSelectionMode)
          SelectionInfoWidget(
            selectedCount: _selectedProductIds.length,
          ),
        Expanded(
          child: _filteredProducts.isEmpty
              ? EmptyStateWidget(
                  isSearching: _searchController.text.isNotEmpty,
                )
              : ProductsListWidget(
                  products: _filteredProducts,
                  isSelectionMode: _isSelectionMode,
                  selectedIds: _selectedProductIds,
                  onToggleSelection: _toggleProductSelection,
                  onEdit: _editProduct,
                  onDelete: _deleteSingleProduct,
                  onMenuAction: _handleMenuAction,
                ),
        ),
      ],
    );
  }

  Widget? _buildFloatingActionButton() {
    if (_isSelectionMode && _selectedProductIds.isNotEmpty) {
      return DeleteFloatingButton(
        selectedCount: _selectedProductIds.length,
        onDelete: _deleteSelectedProducts,
      );
    }
    return null;
  }
}
