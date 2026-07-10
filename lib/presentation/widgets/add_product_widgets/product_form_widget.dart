// products/widgets/product_form_widget.dart
import 'package:flutter/material.dart';
import '../../styles/add_product_styles.dart';
import 'image_section_widget.dart';
import 'form_fields_widget.dart';
import 'save_button_widget.dart';

class ProductFormWidget extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController priceController;
  final TextEditingController stockController;
  final String? selectedImage;
  final bool isLoading;
  final VoidCallback onImageTap;
  final VoidCallback onSave;

  const ProductFormWidget({
    super.key,
    required this.formKey,
    required this.nameController,
    required this.priceController,
    required this.stockController,
    required this.selectedImage,
    required this.isLoading,
    required this.onImageTap,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: AddProductStyles.scaffoldPadding,
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFormTitle(),
            AddProductStyles.largeVerticalSpacing,
            ImageSectionWidget(
              selectedImage: selectedImage,
              onImageTap: onImageTap,
            ),
            AddProductStyles.largeVerticalSpacing,
            ProductNameField(controller: nameController),
            AddProductStyles.largeVerticalSpacing,
            ProductPriceField(controller: priceController),
            AddProductStyles.largeVerticalSpacing,
            ProductStockField(controller: stockController),
            AddProductStyles.extraLargeVerticalSpacing,
            SaveButtonWidget(
              isLoading: isLoading,
              onPressed: onSave,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormTitle() {
    return const Text(
      AddProductStyles.formTitle,
      style: AddProductStyles.titleStyle,
    );
  }
}