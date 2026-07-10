import 'package:flutter/material.dart';
import '../../styles/cashier_styles.dart';

/// Widget untuk kontrol quantity produk (tambah/kurang)
class QuantityControlsWidget extends StatelessWidget {
  final Map<String, dynamic> product;
  final Function(int, int) onQuantityUpdate;

  const QuantityControlsWidget({
    super.key,
    required this.product,
    required this.onQuantityUpdate,
  });

  @override
  Widget build(BuildContext context) {
    int quantity = product['quantity'] ?? 0;
    int productId = product['id'];
    int stock = product['stock'];

    return Container(
      decoration: CashierStyles.quantityControlsDecoration,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildQuantityButton(
            isActive: quantity > 0,
            isAdd: false,
            onTap: quantity > 0 ? () => onQuantityUpdate(productId, -1) : null,
            icon: CashierStyles.removeIcon,
          ),
          Container(
            constraints: CashierStyles.quantityDisplayConstraints,
            padding: CashierStyles.quantityDisplayPaddings,
            child: Text(
              quantity > 0 ? '$quantity' : '',
              style: quantity > 0
                  ? CashierStyles.quantityStyle
                  : CashierStyles.quantityStyle
                      .copyWith(color: CashierStyles.transparentColor),
              textAlign: TextAlign.center,
            ),
          ),
          _buildQuantityButton(
            isActive: stock > 0,
            isAdd: true,
            onTap: stock > 0 ? () => onQuantityUpdate(productId, 1) : null,
            icon: CashierStyles.addQuantityIcon,
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityButton({
    required bool isActive,
    required bool isAdd,
    required VoidCallback? onTap,
    required IconData icon,
  }) {
    return Material(
      color: CashierStyles.transparentColor,
      child: InkWell(
        borderRadius: CashierStyles.quantityButtonBorderRadius,
        onTap: onTap,
        child: Container(
          width: CashierStyles.quantityButtonSize,
          height: CashierStyles.quantityButtonSize,
          decoration: CashierStyles.quantityButtonDecoration(isActive, isAdd),
          child: Icon(
            icon,
            color: isActive
                ? (isAdd
                    ? CashierStyles.greenIconColor
                    : CashierStyles.redIconColor)
                : CashierStyles.greyIconColor,
            size: CashierStyles.defaultIconSize,
          ),
        ),
      ),
    );
  }
}