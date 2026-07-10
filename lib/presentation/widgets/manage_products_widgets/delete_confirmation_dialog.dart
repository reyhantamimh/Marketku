import 'package:flutter/material.dart';
import '../../../data/models/product_model.dart';
import '../../styles/manage_products_styles.dart';

class DeleteConfirmationDialog extends StatelessWidget {
  final ProductModel? singleProduct;
  final int? selectedCount;
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  const DeleteConfirmationDialog({
    super.key,
    this.singleProduct,
    this.selectedCount,
    required this.onCancel,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Konfirmasi Hapus'),
      content: Text(_getConfirmationMessage()),
      actions: [
        _buildCancelButton(),
        _buildConfirmButton(),
      ],
    );
  }

  String _getConfirmationMessage() {
    if (singleProduct != null) {
      return 'Apakah Anda yakin ingin menghapus produk "${singleProduct!.name}"?';
    } else {
      return 'Apakah Anda yakin ingin menghapus ${selectedCount ?? 0} produk yang dipilih?';
    }
  }

  Widget _buildCancelButton() {
    return TextButton(
      onPressed: onCancel,
      child: const Text('Batal'),
    );
  }

  Widget _buildConfirmButton() {
    return ElevatedButton(
      onPressed: onConfirm,
      style: ManageProductsStyles.deleteButtonStyle(),
      child: const Text('Hapus'),
    );
  }
}