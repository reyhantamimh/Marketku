// widgets/cashier_widgets/product_detail_dialog.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../styles/cashier_styles.dart';

class ProductDetailDialog extends StatelessWidget {
  final Map<String, dynamic> product;

  const ProductDetailDialog({
    super.key,
    required this.product,
  });

  static final _formatRupiah = NumberFormat.simpleCurrency(locale: 'id_ID');

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: CashierStyles.transparentColor,
      child: Container(
        constraints: CashierStyles.dialogConstraints,
        decoration: CashierStyles.dialogContainerDecoration,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(context),
            _buildContent(),
            _buildFooter(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: CashierStyles.dialogHeaderPadding,
      decoration: CashierStyles.dialogHeaderDecoration,
      child: Row(
        children: [
          const Icon(
            CashierStyles.dialogInfoIcon,
            color: CashierStyles.whiteIconColor,
            size: CashierStyles.dialogIconSize,
          ),
          CashierStyles.dialogHeaderSpacing,
          const Expanded(
            child: Text(
              'Detail Produk',
              style: CashierStyles.dialogTitleStyle,
            ),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(
              CashierStyles.dialogCloseIcon,
              color: CashierStyles.whiteIconColor,
              size: CashierStyles.dialogIconSize,
            ),
            padding: EdgeInsets.zero,
            constraints: CashierStyles.dialogButtonConstraints,
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return Padding(
      padding: CashierStyles.dialogContentPadding,
      child: Column(
        children: [
          _buildProductImage(),
          CashierStyles.defaultVerticalSpacing,
          _buildProductDetails(),
        ],
      ),
    );
  }

  Widget _buildProductImage() {
    return Container(
      height: CashierStyles.dialogImageSize,
      width: CashierStyles.dialogImageSize,
      decoration: CashierStyles.dialogImageDecoration.copyWith(
        image: DecorationImage(
          image: AssetImage(product["image"]),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildProductDetails() {
    return Column(
      children: [
        _buildDetailRow(
          icon: CashierStyles.dialogProductIcon,
          label: 'Nama Produk',
          value: product['name'],
          valueStyle: CashierStyles.dialogProductNameStyle,
        ),
        CashierStyles.dialogDetailSpacing,
        _buildDetailRow(
          icon: CashierStyles.dialogStockIcon,
          label: 'Stok Tersedia',
          value: '${product['stock']} pcs',
          valueStyle: product['stock'] > 0
              ? CashierStyles.dialogStockInStyle
              : CashierStyles.dialogStockOutStyle,
        ),
        CashierStyles.dialogDetailSpacing,
        if (product['hasDiscount'] == true) ...[
          _buildPriceWithDiscount(),
        ] else ...[
          _buildDetailRow(
            icon: CashierStyles.dialogPriceIcon,
            label: 'Harga',
            value: _formatRupiah.format(product['price']),
            valueStyle: CashierStyles.dialogRegularPriceStyle,
          ),
        ],
        if (product['quantity'] != null && product['quantity'] > 0) ...[
          CashierStyles.dialogDetailSpacing,
          _buildDetailRow(
            icon: CashierStyles.dialogCartItemIcon,
            label: 'Dalam Keranjang',
            value: '${product['quantity']} pcs',
            valueStyle: CashierStyles.dialogCartQuantityStyle,
          ),
        ],
      ],
    );
  }

  Widget _buildPriceWithDiscount() {
    return Column(
      children: [
        _buildDetailRow(
          icon: CashierStyles.dialogPriceIcon,
          label: 'Harga Asli',
          value: _formatRupiah.format(product['price']),
          valueStyle: CashierStyles.dialogOriginalPriceStyle,
        ),
        CashierStyles.dialogPriceSpacing,
        _buildDetailRow(
          icon: CashierStyles.dialogDiscountIcon,
          label: 'Harga Diskon',
          value: _formatRupiah.format(product['discountedPrice']),
          valueStyle: CashierStyles.dialogDiscountedPriceStyle,
        ),
        CashierStyles.dialogDiscountSpacing,
        Container(
          padding: CashierStyles.dialogDiscountTagPadding,
          decoration: CashierStyles.dialogDiscountTagDecoration,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                CashierStyles.dialogDiscountIcon,
                size: CashierStyles.dialogDiscountIconSize,
                color: CashierStyles.dialogDiscountTextColor,
              ),
              CashierStyles.dialogDiscountIconSpacing,
              Text(
                'Hemat ${_formatRupiah.format(product['price'] - product['discountedPrice'])} (${product['discount'].toStringAsFixed(0)}%)',
                style: CashierStyles.dialogSavingsStyle,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
    TextStyle? valueStyle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: CashierStyles.dialogIconPadding,
          decoration: CashierStyles.dialogIconContainerDecoration,
          child: Icon(
            icon,
            size: CashierStyles.dialogDetailIconSize,
            color: CashierStyles.dialogIconColor,
          ),
        ),
        CashierStyles.dialogIconSpacing,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: CashierStyles.dialogLabelStyle,
              ),
              CashierStyles.dialogValueSpacing,
              Text(
                value,
                style: valueStyle ?? CashierStyles.dialogValueStyle,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: CashierStyles.dialogFooterPadding,
      decoration: CashierStyles.dialogFooterDecoration,
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: CashierStyles.dialogButtonStyles,
              child: const Text(
                'Tutup',
                style: CashierStyles.dialogButtonStyle,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Static method to show the dialog
  static void show(BuildContext context, Map<String, dynamic> product) {
    showDialog(
      context: context,
      builder: (context) => ProductDetailDialog(product: product),
    );
  }
}
