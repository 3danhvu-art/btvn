// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import '../models/ecommerce_models.dart';
import '../utils/price_formatter.dart';
import '../widgets/category_chip_card.dart';
import '../widgets/product_card.dart';
import '../widgets/promo_banner.dart';

class EcommerceHomeScreen extends StatefulWidget {
  const EcommerceHomeScreen({super.key});

  @override
  State<EcommerceHomeScreen> createState() => _EcommerceHomeScreenState();
}

class _EcommerceHomeScreenState extends State<EcommerceHomeScreen> {
  final List<ProductCategory> _categories = ProductCategory.defaults;
  final List<ProductItem> _allProducts = ProductItem.featured;

  int _cartCount = 0;
  final Set<String> _favoriteProductIds = <String>{};
  String? _selectedCategoryId;
  int _currentNavIndex = 0;

  List<ProductItem> get _visibleProducts {
    if (_selectedCategoryId == null) {
      return _allProducts;
    }
    return _allProducts
        .where((item) => item.categoryId == _selectedCategoryId)
        .toList();
  }

  String get _activeCategoryLabel {
    if (_selectedCategoryId == null) {
      return 'Tất cả';
    }
    return _categories
        .firstWhere((c) => c.id == _selectedCategoryId)
        .name;
  }

  void _addToCart(ProductItem product) {
    setState(() {
      _cartCount++;
    });
    _showSnackBar('Đã thêm ${product.name} vào giỏ hàng ($_cartCount sản phẩm).');
  }

  void _toggleFavorite(String productId) {
    setState(() {
      if (_favoriteProductIds.contains(productId)) {
        _favoriteProductIds.remove(productId);
      } else {
        _favoriteProductIds.add(productId);
      }
    });
  }

  void _selectCategory(String? categoryId) {
    setState(() {
      if (_selectedCategoryId == categoryId) {
        _selectedCategoryId = null;
      } else {
        _selectedCategoryId = categoryId;
      }
    });
  }

  void _onPromoBuyNow() {
    _showSnackBar(
      'Ưu đãi cuối năm: Giảm đến 50% tất cả thiết bị công nghệ chính hãng!',
    );
  }

  void _showSnackBar(String message) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF1E1B4B),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: _buildAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSearchBar(),
              const SizedBox(height: 16),
              PromoBanner(onBuyNowPressed: _onPromoBuyNow),
              const SizedBox(height: 22),
              _buildCategoriesSection(),
              const SizedBox(height: 22),
              _buildFeaturedHeader(),
              const SizedBox(height: 12),
              _buildResponsiveProductGrid(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      elevation: 0,
      toolbarHeight: 64,
      titleSpacing: 16,
      title: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: 'TechStore',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF0F172A),
                    letterSpacing: -0.4,
                  ),
                ),
                TextSpan(
                  text: '.',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF4F46E5),
                  ),
                ),
              ],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            'Khám phá công nghệ mới',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF64748B),
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          tooltip: 'Thông báo',
          onPressed: () {
            _showSnackBar('Bạn chưa có thông báo mới.');
          },
          icon: const Icon(
            Icons.notifications_none_rounded,
            color: Color(0xFF1E293B),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Center(
            child: InkWell(
              onTap: () {
                _showSnackBar('Giỏ hàng hiện có $_cartCount sản phẩm.');
              },
              borderRadius: BorderRadius.circular(14),
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Icon(
                      Icons.shopping_cart_outlined,
                      size: 26,
                      color: Color(0xFF0F172A),
                    ),
                    Positioned(
                      top: -6,
                      right: -7,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 2,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 19,
                          minHeight: 19,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF4F46E5),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.white, width: 1.5),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          '$_cartCount',
                          key: const Key('cart_badge_count'),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: const Color(0xFFE2E8F0)),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(15, 23, 42, 0.03),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: 'Tìm kiếm sản phẩm...',
          hintStyle: TextStyle(
            color: Color(0xFF94A3B8),
            fontSize: 14.5,
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: Color(0xFF64748B),
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        ),
      ),
    );
  }

  Widget _buildCategoriesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Danh mục',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0F172A),
              ),
            ),
            TextButton(
              key: const Key('view_all_categories_btn'),
              onPressed: () => _selectCategory(null),
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF4F46E5),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              ),
              child: const Text(
                'Xem tất cả',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            for (int i = 0; i < _categories.length; i++) ...[
              if (i > 0) const SizedBox(width: 8),
              Expanded(
                child: CategoryChipCard(
                  category: _categories[i],
                  isSelected: _selectedCategoryId == _categories[i].id,
                  onTap: () => _selectCategory(_categories[i].id),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildFeaturedHeader() {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'Sản phẩm nổi bật',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: const Color(0xFFFEF2F2),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFFECACA)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.favorite_rounded,
                size: 14,
                color: Color(0xFFEF4444),
              ),
              const SizedBox(width: 4),
              Text(
                '${_favoriteProductIds.length}',
                key: const Key('favorite_total_count'),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFFDC2626),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: () => _selectCategory(null),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFFEEF2FF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _activeCategoryLabel,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF4338CA),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResponsiveProductGrid() {
    final List<ProductItem> products = _visibleProducts;

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final int columns = calculateProductColumns(constraints.maxWidth);
        final List<Widget> rows = <Widget>[];

        for (int i = 0; i < products.length; i += columns) {
          final List<Widget> rowChildren = <Widget>[];
          for (int col = 0; col < columns; col++) {
            if (col > 0) {
              rowChildren.add(const SizedBox(width: 12));
            }
            final int index = i + col;
            if (index < products.length) {
              final ProductItem item = products[index];
              rowChildren.add(
                Expanded(
                  child: ProductCard(
                    product: item,
                    isFavorite: _favoriteProductIds.contains(item.id),
                    onToggleFavorite: () => _toggleFavorite(item.id),
                    onAddToCart: () => _addToCart(item),
                  ),
                ),
              );
            } else {
              rowChildren.add(const Expanded(child: SizedBox()));
            }
          }

          rows.add(
            Padding(
              padding: EdgeInsets.only(
                bottom: i + columns < products.length ? 12 : 0,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: rowChildren,
              ),
            ),
          );
        }

        return Column(
          key: Key('product_grid_cols_$columns'),
          children: rows,
        );
      },
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
      ),
      child: BottomNavigationBar(
        currentIndex: _currentNavIndex,
        onTap: (index) {
          setState(() {
            _currentNavIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF4F46E5),
        unselectedItemColor: const Color(0xFF64748B),
        selectedLabelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        elevation: 0,
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Trang chủ',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_outlined),
            activeIcon: Icon(Icons.grid_view_rounded),
            label: 'Danh mục',
          ),
          BottomNavigationBarItem(
            icon: _buildFavoriteNavIcon(isActive: false),
            activeIcon: _buildFavoriteNavIcon(isActive: true),
            label: 'Yêu thích',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            activeIcon: Icon(Icons.person_rounded),
            label: 'Tài khoản',
          ),
        ],
      ),
    );
  }

  Widget _buildFavoriteNavIcon({required bool isActive}) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Icon(isActive ? Icons.favorite_rounded : Icons.favorite_border_rounded),
        if (_favoriteProductIds.isNotEmpty)
          Positioned(
            top: -4,
            right: -8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
              decoration: BoxDecoration(
                color: const Color(0xFFEF4444),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${_favoriteProductIds.length}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 9.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
