import 'package:flutter/material.dart';
import '../../../data/models/product_model.dart';
import 'product_item_widget.dart';

class ProductsListWidget extends StatelessWidget {
  final List<ProductModel> products;
  final bool isSelectionMode;
  final Set<int> selectedIds;
  final Function(ProductModel) onToggleSelection;
  final Function(ProductModel) onEdit;
  final Function(ProductModel) onDelete;
  final Function(ProductModel, String) onMenuAction;

  const ProductsListWidget({
    super.key,
    required this.products,
    required this.isSelectionMode,
    required this.selectedIds,
    required this.onToggleSelection,
    required this.onEdit,
    required this.onDelete,
    required this.onMenuAction,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: products.length,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemBuilder: (context, index) {
        final product = products[index];
        return ProductItemWidget(
          product: product,
          isSelected: selectedIds.contains(product.id),
          isSelectionMode: isSelectionMode,
          onTap: () => onToggleSelection(product),
          onToggleSelection: () => onToggleSelection(product),
          onMenuSelected: (action) => onMenuAction(product, action), // Fixed: using onMenuAction correctly
        );
      },
    );
  }
}