// products/widgets/image_section_widget.dart
import 'package:flutter/material.dart';
import '../../styles/add_product_styles.dart';

class ImageSectionWidget extends StatelessWidget {
  final String? selectedImage;
  final VoidCallback onImageTap;

  const ImageSectionWidget({
    super.key,
    required this.selectedImage,
    required this.onImageTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          AddProductStyles.imageLabel,
          style: AddProductStyles.sectionLabelStyle,
        ),
        AddProductStyles.smallVerticalSpacing,
        _buildImageContainer(),
      ],
    );
  }

  Widget _buildImageContainer() {
    return GestureDetector(
      onTap: onImageTap,
      child: Container(
        height: AddProductStyles.imageContainerHeight,
        width: double.infinity,
        decoration: AddProductStyles.imageContainerDecoration,
        child: selectedImage != null
            ? _buildSelectedImage()
            : _buildImagePlaceholder(),
      ),
    );
  }

  Widget _buildSelectedImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AddProductStyles.borderRadius),
      child: Image.asset(
        selectedImage!,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _buildImageError(),
      ),
    );
  }

  Widget _buildImageError() {
    return Container(
      decoration: AddProductStyles.imageErrorDecoration,
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            AddProductStyles.imageErrorIcon,
            size: AddProductStyles.imageErrorIconSize,
            color: AddProductStyles.secondaryTextColor,
          ),
          AddProductStyles.smallVerticalSpacing,
          Text(
            AddProductStyles.imageErrorText,
            style: AddProductStyles.imageErrorTextStyle,
          ),
        ],
      ),
    );
  }

  Widget _buildImagePlaceholder() {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          AddProductStyles.imagePlaceholderIcon,
          size: AddProductStyles.imagePlaceholderIconSize,
          color: AddProductStyles.secondaryTextColor,
        ),
        AddProductStyles.smallVerticalSpacing,
        Text(
          AddProductStyles.imagePlaceholderText,
          style: AddProductStyles.imagePlaceholderTextStyle,
        ),
      ],
    );
  }
}