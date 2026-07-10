import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../styles/cashier_styles.dart';

/// Widget untuk tombol checkout
class CheckoutButtonWidget extends StatelessWidget {
  final int totalItem;
  final int totalHarga;
  final VoidCallback onCheckout;

  const CheckoutButtonWidget({
    super.key,
    required this.totalItem,
    required this.totalHarga,
    required this.onCheckout,
  });

  static final _formatRupiah = NumberFormat.simpleCurrency(locale: 'id_ID');
  
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: InkWell(
        onTap: onCheckout,
        child: Container(
          margin: CashierStyles.allSidesPadding,
          height: CashierStyles.checkoutButtonHeight,
          width: double.infinity,
          decoration: CashierStyles.checkoutButtonDecoration(totalItem > 0),
          child: Padding(
            padding: CashierStyles.checkoutButtonPadding,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    "Total: ($totalItem item) = ${_formatRupiah.format(totalHarga)}",
                    style: CashierStyles.checkoutButtonStyle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                CashierStyles.checkoutHorizontalSpacing,
                const Icon(
                  CashierStyles.cartIcon,
                  color: CashierStyles.whiteIconColor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}