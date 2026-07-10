// products/widgets/form_fields_widget.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../styles/add_product_styles.dart';

class ProductNameField extends StatelessWidget {
  final TextEditingController controller;

  const ProductNameField({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          AddProductStyles.nameLabel,
          style: AddProductStyles.sectionLabelStyle,
        ),
        AddProductStyles.smallVerticalSpacing,
        TextFormField(
          controller: controller,
          decoration: AddProductStyles.getInputDecoration(
            hintText: AddProductStyles.nameHint,
            prefixIcon: AddProductStyles.nameIcon,
          ),
          validator: AddProductStyles.validateName,
        ),
      ],
    );
  }
}

class ProductPriceField extends StatelessWidget {
  final TextEditingController controller;

  const ProductPriceField({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          AddProductStyles.priceLabel,
          style: AddProductStyles.sectionLabelStyle,
        ),
        AddProductStyles.smallVerticalSpacing,
        TextFormField(
          controller: controller,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: AddProductStyles.getInputDecoration(
            hintText: AddProductStyles.priceHint,
            prefixIcon: AddProductStyles.priceIcon,
            prefixText: AddProductStyles.pricePrefix,
          ),
          validator: AddProductStyles.validatePrice,
        ),
      ],
    );
  }
}

class ProductStockField extends StatelessWidget {
  final TextEditingController controller;

  const ProductStockField({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          AddProductStyles.stockLabel,
          style: AddProductStyles.sectionLabelStyle,
        ),
        AddProductStyles.smallVerticalSpacing,
        TextFormField(
          controller: controller,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: AddProductStyles.getInputDecoration(
            hintText: AddProductStyles.stockHint,
            prefixIcon: AddProductStyles.stockIcon,
          ),
          validator: AddProductStyles.validateStock,
        ),
      ],
    );
  }
}