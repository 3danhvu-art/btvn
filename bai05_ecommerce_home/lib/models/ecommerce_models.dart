// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

class ProductCategory {
  final String id;
  final String name;
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;

  const ProductCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
  });

  static const List<ProductCategory> defaults = [
    ProductCategory(
      id: 'phone',
      name: 'Điện thoại',
      icon: Icons.smartphone_rounded,
      iconColor: Color(0xFF2563EB),
      backgroundColor: Color(0xFFEFF6FF),
    ),
    ProductCategory(
      id: 'laptop',
      name: 'Laptop',
      icon: Icons.laptop_mac_rounded,
      iconColor: Color(0xFF7C3AED),
      backgroundColor: Color(0xFFF5F3FF),
    ),
    ProductCategory(
      id: 'audio',
      name: 'Tai nghe',
      icon: Icons.headphones_rounded,
      iconColor: Color(0xFFEA580C),
      backgroundColor: Color(0xFFFFF7ED),
    ),
    ProductCategory(
      id: 'watch',
      name: 'Đồng hồ',
      icon: Icons.watch_rounded,
      iconColor: Color(0xFF0D9488),
      backgroundColor: Color(0xFFF0FDFA),
    ),
  ];
}

class ProductItem {
  final String id;
  final String name;
  final String categoryId;
  final String imageAsset;
  final int originalPrice;
  final int salePrice;

  const ProductItem({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.imageAsset,
    required this.originalPrice,
    required this.salePrice,
  });

  /// Tính phần trăm giảm giá tự động từ giá gốc và giá bán.
  int get discountPercent {
    if (originalPrice <= 0 || salePrice >= originalPrice) {
      return 0;
    }
    return (((originalPrice - salePrice) * 100) / originalPrice).round();
  }

  static const List<ProductItem> featured = [
    ProductItem(
      id: 'iphone_16',
      name: 'iPhone 16',
      categoryId: 'phone',
      imageAsset: 'assets/images/iphone_16.jpg',
      originalPrice: 22990000,
      salePrice: 19990000,
    ),
    ProductItem(
      id: 'macbook_air',
      name: 'MacBook Air',
      categoryId: 'laptop',
      imageAsset: 'assets/images/macbook_air.jpg',
      originalPrice: 27990000,
      salePrice: 24990000,
    ),
    ProductItem(
      id: 'sony_headphones',
      name: 'Sony Headphones',
      categoryId: 'audio',
      imageAsset: 'assets/images/sony_headphones.jpg',
      originalPrice: 7990000,
      salePrice: 5990000,
    ),
    ProductItem(
      id: 'smart_watch',
      name: 'Smart Watch',
      categoryId: 'watch',
      imageAsset: 'assets/images/smart_watch.jpg',
      originalPrice: 5990000,
      salePrice: 4490000,
    ),
  ];
}
