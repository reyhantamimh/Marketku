import 'package:flutter/material.dart';
import '../../../data/models/product_model.dart';

class EditProductDialog extends StatefulWidget {
  final ProductModel product;
  final Function(Map<String, dynamic>) onSave;
  final VoidCallback onCancel;

  const EditProductDialog({
    super.key,
    required this.product,
    required this.onSave,
    required this.onCancel,
  });

  @override
  State<EditProductDialog> createState() => _EditProductDialogState();
}

class _EditProductDialogState extends State<EditProductDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _priceController;
  late final TextEditingController _stockController;
  late final TextEditingController _discountController;
  
  bool _isProcessing = false;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.product.name);
    _priceController = TextEditingController(text: widget.product.price.toString());
    _stockController = TextEditingController(text: widget.product.stock.toString());
    _discountController = TextEditingController(text: widget.product.discount.toString());
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    _discountController.dispose();
    super.dispose();
  }

  void _handleCancel() {
    if (_isProcessing) return;
    widget.onCancel();
  }

  Future<void> _handleSave() async {
    if (_isProcessing) return;
    
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isProcessing = true;
    });

    try {
      final data = {
        'name': _nameController.text.trim(),
        'price': int.parse(_priceController.text.trim()),
        'stock': int.parse(_stockController.text.trim()),
        'discount': double.parse(
          _discountController.text.trim().isEmpty ? '0' : _discountController.text.trim()
        ),
      };
      
      await widget.onSave(data);
      
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isProcessing = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Nama produk harus diisi';
    }
    return null;
  }

  String? _validatePrice(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Harga harus diisi';
    }
    final price = int.tryParse(value.trim());
    if (price == null || price <= 0) {
      return 'Harga harus berupa angka positif';
    }
    return null;
  }

  String? _validateStock(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Stok harus diisi';
    }
    final stock = int.tryParse(value.trim());
    if (stock == null || stock < 0) {
      return 'Stok harus berupa angka non-negatif';
    }
    return null;
  }

  String? _validateDiscount(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null; // Discount is optional
    }
    final discount = double.tryParse(value.trim());
    if (discount == null || discount < 0 || discount > 100) {
      return 'Diskon harus berupa angka antara 0-100';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Produk'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nama Produk',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.shopping_bag),
                ),
                enabled: !_isProcessing,
                validator: _validateName,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Harga',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.attach_money),
                  prefixText: 'Rp ',
                ),
                enabled: !_isProcessing,
                validator: _validatePrice,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _stockController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Stok',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.inventory),
                ),
                enabled: !_isProcessing,
                validator: _validateStock,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _discountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Diskon (%)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.discount),
                  suffixText: '%',
                  hintText: '0',
                ),
                enabled: !_isProcessing,
                validator: _validateDiscount,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isProcessing ? null : _handleCancel,
          child: Text(
            'Batal',
            style: TextStyle(
              color: _isProcessing ? Colors.grey : null,
            ),
          ),
        ),
        ElevatedButton(
          onPressed: _isProcessing ? null : _handleSave,
          style: ElevatedButton.styleFrom(
            backgroundColor: _isProcessing ? Colors.grey : Colors.blue,
          ),
          child: _isProcessing
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : const Text(
                  'Simpan',
                  style: TextStyle(color: Colors.white),
                ),
        ),
      ],
    );
  }
}