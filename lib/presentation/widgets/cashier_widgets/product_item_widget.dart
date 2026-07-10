import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../styles/cashier_styles.dart';
import 'quantity_controls_widget.dart';
import 'product_detail_dialog.dart';

/// Widget untuk menampilkan item produk
class ProductItemWidget extends StatelessWidget {
  final Map<String, dynamic> product;
  final Function(int, int) onQuantityUpdate;

  const ProductItemWidget({
    super.key,
    required this.product,
    required this.onQuantityUpdate,
  });

  static final _formatRupiah = NumberFormat.simpleCurrency(locale: 'id_ID');

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showProductDetail(context),
      child: Container(
        height: CashierStyles.productItemHeight,
        decoration: CashierStyles.productContainerDecoration.copyWith(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            _buildProductImage(),
            Expanded(
              child: Padding(
                padding: CashierStyles.smallAllSidesPadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildProductInfo(),
                    _buildPriceSection(),
                  ],
                ),
              ),
            ),
            Padding(
              padding: CashierStyles.rightOnlyPadding,
              child: QuantityControlsWidget(
                product: product,
                onQuantityUpdate: onQuantityUpdate,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductImage() {
    return Container(
      height: CashierStyles.productItemHeight,
      width: CashierStyles.productImageSize,
      decoration: CashierStyles.productImageDecoration.copyWith(
        image: DecorationImage(
          image: AssetImage(product["image"]),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildProductInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          product["name"],
          style: CashierStyles.productNameStyle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        CashierStyles.smallVerticalSpacing,
        Text(
          "Stok: ${product['stock']}",
          style: product['stock'] > 0
              ? CashierStyles.stockInStyle
              : CashierStyles.stockOutStyle,
        ),
      ],
    );
  }

  Widget _buildPriceSection() {
    if (product['hasDiscount'] == true) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _formatRupiah.format(product['price']),
            style: CashierStyles.originalPriceStyle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          CashierStyles.smallVerticalSpacing,
          Row(
            children: [
              Expanded(
                child: Text(
                  _formatRupiah.format(product['discountedPrice']),
                  style: CashierStyles.productPriceStyle.copyWith(
                    color: CashierStyles.discountedPriceStyle.color,
                    fontWeight: CashierStyles.discountedPriceStyle.fontWeight,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              CashierStyles.discountHorizontalSpacing,
              Container(
                padding: CashierStyles.discountBadgePadding,
                decoration: CashierStyles.discountBadgeDecoration,
                child: Text(
                  '${product['discount'].toStringAsFixed(0)}%',
                  style: CashierStyles.discountBadgeStyle,
                ),
              ),
            ],
          ),
        ],
      );
    } else {
      return Text(
        _formatRupiah.format(product['price']),
        style: CashierStyles.productPriceStyle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
    }
  }

  void _showProductDetail(BuildContext context) {
    ProductDetailDialog.show(context, product);
  }
}