// products/widgets/save_button_widget.dart
import 'package:flutter/material.dart';
import '../../styles/add_product_styles.dart';

class SaveButtonWidget extends StatelessWidget {
  final bool isLoading;
  final VoidCallback? onPressed;

  const SaveButtonWidget({
    super.key,
    required this.isLoading,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: AddProductStyles.buttonHeight,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: AddProductStyles.primaryButtonStyle,
        child: isLoading ? _buildLoadingIndicator() : _buildButtonText(),
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return const SizedBox(
      height: AddProductStyles.loadingIndicatorSize,
      width: AddProductStyles.loadingIndicatorSize,
      child: CircularProgressIndicator(
        strokeWidth: AddProductStyles.loadingIndicatorStrokeWidth,
        valueColor: AlwaysStoppedAnimation<Color>(
          AddProductStyles.loadingIndicatorColor,
        ),
      ),
    );
  }

  Widget _buildButtonText() {
    return const Text(
      AddProductStyles.saveButtonText,
      style: AddProductStyles.buttonTextStyle,
    );
  }
}