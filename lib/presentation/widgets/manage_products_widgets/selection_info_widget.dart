import 'package:flutter/material.dart';
import '../../styles/manage_products_styles.dart';

class SelectionInfoWidget extends StatelessWidget {
  final int selectedCount;

  const SelectionInfoWidget({
    super.key,
    required this.selectedCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: ManageProductsStyles.selectionInfoPadding,
      color: ManageProductsStyles.selectionInfoBackgroundColor,
      child: Row(
        children: [
          const Icon(
            Icons.info_outline, 
            color: ManageProductsStyles.infoColor
          ),
          const SizedBox(width: 8),
          Text(
            '$selectedCount produk dipilih',
            style: ManageProductsStyles.selectionInfoStyle,
          ),
        ],
      ),
    );
  }
}
