import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../data/models/product_model.dart';
import '../../styles/manage_products_styles.dart';

class ProductItemWidget extends StatelessWidget {
  final ProductModel product;
  final bool isSelected;
  final bool isSelectionMode;
  final VoidCallback onTap;
  final VoidCallback onToggleSelection;
  final Function(String) onMenuSelected;

  static final formatRupiah = NumberFormat.simpleCurrency(locale: 'id_ID');

  const ProductItemWidget({
    super.key,
    required this.product,
    required this.isSelected,
    required this.isSelectionMode,
    required this.onTap,
    required this.onToggleSelection,
    required this.onMenuSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: ManageProductsStyles.itemMargin,
      decoration:
          ManageProductsStyles.productItemDecoration(isSelected: isSelected),
      child: InkWell(
        onTap: isSelectionMode ? onTap : null,
        borderRadius: BorderRadius.circular(ManageProductsStyles.borderRadius),
        child: Padding(
          padding: ManageProductsStyles.itemPadding,
          child: Row(
            children: [
              if (isSelectionMode) _buildCheckbox(),
              _buildProductImage(),
              const SizedBox(width: 12),
              Expanded(child: _buildProductInfo()),
              if (!isSelectionMode) _buildProductMenu(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCheckbox() {
    return Padding(
      padding: ManageProductsStyles.checkboxPadding,
      child: Checkbox(
        value: isSelected,
        onChanged: (_) => onToggleSelection(),
        activeColor: ManageProductsStyles.primaryColor,
      ),
    );
  }

  Widget _buildProductImage() {
    return Container(
      height: ManageProductsStyles.productImageSize,
      width: ManageProductsStyles.productImageSize,
      decoration: ManageProductsStyles.productImageDecoration().copyWith(
        image: product.image != null
            ? DecorationImage(
                image: AssetImage(product.image!),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: product.image == null
          ? const Icon(Icons.image, color: Colors.grey)
          : null,
    );
  }

  Widget _buildProductInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          product.name,
          style: ManageProductsStyles.productNameStyle,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        _buildPriceSection(),
        const SizedBox(height: 4),
        Text(
          'Stok: ${product.stock}',
          style: ManageProductsStyles.stockTextStyle(product.stock),
        ),
      ],
    );
  }

  Widget _buildPriceSection() {
    if (product.hasDiscount) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                formatRupiah.format(product.price),
                style: ManageProductsStyles.originalPriceStyle,
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: ManageProductsStyles.discountBadgeDecoration(),
                child: Text(
                  '${product.discount.toStringAsFixed(0)}%',
                  style: ManageProductsStyles.discountLabelStyle,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            formatRupiah.format(product.discountedPrice),
            style: ManageProductsStyles.discountedPriceStyle,
          ),
        ],
      );
    } else {
      return Text(
        formatRupiah.format(product.price),
        style: ManageProductsStyles.regularPriceStyle,
      );
    }
  }

  Widget _buildProductMenu() {
    return PopupMenuButton<String>(
      onSelected: onMenuSelected,
      itemBuilder: (context) => [
        const PopupMenuItem(
          value: 'edit',
          child: Row(
            children: [
              Icon(Icons.edit, color: ManageProductsStyles.primaryColor),
              SizedBox(width: 8),
              Text('Edit'),
            ],
          ),
        ),
        const PopupMenuItem(
          value: 'view',
          child: Row(
            children: [
              Icon(Icons.visibility, color: ManageProductsStyles.primaryColor),
              SizedBox(width: 8),
              Text('Lihat Detail'),
            ],
          ),
        ),
        const PopupMenuItem(
          value: 'delete',
          child: Row(
            children: [
              Icon(Icons.delete, color: ManageProductsStyles.errorColor),
              SizedBox(width: 8),
              Text('Hapus'),
            ],
          ),
        ),
      ],
    );
  }
}
