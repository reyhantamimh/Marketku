import 'package:flutter/material.dart';
import '../../styles/manage_products_styles.dart';

class DeleteFloatingButton extends StatelessWidget {
  final int selectedCount;
  final VoidCallback onDelete;

  const DeleteFloatingButton({
    super.key,
    required this.selectedCount,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: onDelete,
      backgroundColor: ManageProductsStyles.errorColor,
      icon: const Icon(Icons.delete, color: Colors.white),
      label: Text(
        'Hapus ($selectedCount)',
        style: ManageProductsStyles.floatingButtonStyle,
      ),
    );
  }
}