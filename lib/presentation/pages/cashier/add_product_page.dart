// products/add_product_page.dart
import 'package:flutter/material.dart';
import '../../../data/models/product_model.dart';
import '../../../core/services/database_helper.dart';
import '../../styles/add_product_styles.dart';
import '../../widgets/add_product_widgets/product_form_widget.dart';
import '../../widgets/add_product_widgets/image_picker_widget.dart';

class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key});

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final _formKey = GlobalKey<FormState>();
  final DatabaseHelper _databaseHelper = DatabaseHelper();

  // Controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _stockController = TextEditingController();

  // State variables
  bool _isLoading = false;
  String? _selectedImage;

  @override
  void initState() {
    super.initState();
    _selectedImage = AddProductStyles.defaultImage;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    super.dispose();
  }

  // ======================== BUSINESS LOGIC METHODS ========================
  Future<void> _saveProduct() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);

    try {
      final product = ProductModel(
        name: _nameController.text.trim(),
        price: int.parse(_priceController.text),
        stock: int.parse(_stockController.text),
        image: _selectedImage,
      );

      await _databaseHelper.insertProduct(product);

      if (mounted) {
        _showSuccessSnackBar();
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        _showErrorSnackBar(e.toString());
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showSuccessSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(AddProductStyles.saveSuccessMessage),
        backgroundColor: AddProductStyles.successColor,
      ),
    );
  }

  void _showErrorSnackBar(String error) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AddProductStyles.getErrorMessage(error)),
        backgroundColor: AddProductStyles.errorColor,
      ),
    );
  }

  void _showImagePicker() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) => ImagePickerModal(
        selectedImage: _selectedImage,
        onImageSelected: _selectImage,
      ),
    );
  }

  void _selectImage(String imagePath) {
    setState(() => _selectedImage = imagePath);
    Navigator.pop(context);
  }

  // ======================== BUILD METHODS ========================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _isLoading ? _buildLoadingState() : _buildForm(),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: const Text(AddProductStyles.pageTitle),
      backgroundColor: AddProductStyles.appBarColor,
      foregroundColor: AddProductStyles.appBarForegroundColor,
      elevation: AddProductStyles.appBarElevation,
      leading: IconButton(
        icon: const Icon(AddProductStyles.backIcon),
        onPressed: () => Navigator.pop(context),
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildForm() {
    return ProductFormWidget(
      formKey: _formKey,
      nameController: _nameController,
      priceController: _priceController,
      stockController: _stockController,
      selectedImage: _selectedImage,
      isLoading: _isLoading,
      onImageTap: _showImagePicker,
      onSave: _saveProduct,
    );
  }
}