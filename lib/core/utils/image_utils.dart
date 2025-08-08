import 'package:flutter/material.dart';
import 'package:redat_mobile/core/theme/colors.dart';

class ImageUtils {
  static Widget getImageWidget({
    required String imagePath,
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    BorderRadius? borderRadius,
  }) {
    final isNetworkImage = imagePath.startsWith('http');

    if (imagePath.trim().isEmpty) {
      return _buildPlaceholder(width, borderRadius);
    }

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        color: AppColors.lightGrey,
      ),
      child: ClipRRect(
        borderRadius: borderRadius ?? BorderRadius.zero,
        child: isNetworkImage
            ? Image.network(
                imagePath,
                fit: fit,
                errorBuilder: (context, error, stackTrace) =>
                    _buildPlaceholder(width, borderRadius),
              )
            : Image.asset(
                imagePath,
                fit: fit,
                errorBuilder: (context, error, stackTrace) =>
                    _buildPlaceholder(width, borderRadius),
              ),
      ),
    );
  }

  static Widget _buildPlaceholder(double? width, BorderRadius? borderRadius) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.blue.withOpacity(0.1),
        borderRadius: borderRadius,
      ),
      child: Icon(
        Icons.person,
        size: width != null ? width * 0.4 : 40,
        color: AppColors.blue,
      ),
    );
  }


  static String getCategoryImagePath(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case 'cleaning':
        return 'assets/images/cleaning.jpg';
      case 'cooking':
        return 'assets/images/cooking.jpg';
      case 'laundry':
        return 'assets/images/laundry.jpg';
      case 'childcare':
        return 'assets/images/childcare.jpg';
      case 'elderly care':
        return 'assets/images/elderly_care.jpg';
      case 'gardening':
        return 'assets/images/gardening.jpg';
      default:
        return 'assets/images/test.jpg';
    }
  }

  static String getEmployeeImagePath(String employeeId) {
    return 'assets/images/employee$employeeId.jpg';
  }
} 