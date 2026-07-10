// products/widgets/image_picker_modal.dart
import 'package:flutter/material.dart';
import '../../styles/add_product_styles.dart';

class ImagePickerModal extends StatelessWidget {
  final String? selectedImage;
  final Function(String) onImageSelected;

  const ImagePickerModal({
    super.key,
    required this.selectedImage,
    required this.onImageSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AddProductStyles.modalHeight,
      padding: AddProductStyles.modalPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            AddProductStyles.modalTitle,
            style: AddProductStyles.modalTitleStyle,
          ),
          AddProductStyles.mediumVerticalSpacing,
          Expanded(child: _buildImageGrid()),
        ],
      ),
    );
  }

  Widget _buildImageGrid() {
    return GridView.builder(
      gridDelegate: AddProductStyles.imagePickerGridDelegate,
      itemCount: AddProductStyles.availableImages.length,
      itemBuilder: (context, index) {
        final imagePath = AddProductStyles.availableImages[index];
        final isSelected = selectedImage == imagePath;
        return ImageGridItem(
          imagePath: imagePath,
          isSelected: isSelected,
          onTap: () => onImageSelected(imagePath),
        );
      },
    );
  }
}

class ImageGridItem extends StatelessWidget {
  final String imagePath;
  final bool isSelected;
  final VoidCallback onTap;

  const ImageGridItem({
    super.key,
    required this.imagePath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: AddProductStyles.getImagePickerDecoration(isSelected),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AddProductStyles.borderRadius),
          child: Image.asset(
            imagePath,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => _buildImageError(),
          ),
        ),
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
}