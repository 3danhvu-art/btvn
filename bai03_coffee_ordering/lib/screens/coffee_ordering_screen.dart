// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import '../models/coffee_order_models.dart';
import '../utils/coffee_price_calculator.dart';
import '../widgets/size_selector_card.dart';
import '../widgets/topping_tile.dart';

class CoffeeOrderingScreen extends StatefulWidget {
  final CoffeeDrink drink;

  const CoffeeOrderingScreen({
    super.key,
    this.drink = CoffeeDrink.caramelMacchiato,
  });

  @override
  State<CoffeeOrderingScreen> createState() => _CoffeeOrderingScreenState();
}

class _CoffeeOrderingScreenState extends State<CoffeeOrderingScreen> {
  static const int _minQuantity = 1;
  static const int _maxQuantity = 10;

  final List<DrinkSizeOption> _sizes = DrinkSizeOption.defaults;
  final List<ToppingOption> _toppings = ToppingOption.defaults;

  String _selectedSizeCode = 'M';
  final Set<String> _selectedToppingIds = <String>{};
  int _quantity = 1;

  DrinkSizeOption get _selectedSize =>
      _sizes.firstWhere((size) => size.code == _selectedSizeCode);

  int get _toppingPrice =>
      CoffeePriceCalculator.calculateToppingsPrice(_toppings, _selectedToppingIds);

  int get _totalPrice => CoffeePriceCalculator.calculateTotalPrice(
        sizePrice: _selectedSize.price,
        toppingPrice: _toppingPrice,
        quantity: _quantity,
      );

  void _selectSize(String code) {
    setState(() {
      _selectedSizeCode = code;
    });
  }

  void _toggleTopping(String toppingId, bool selected) {
    setState(() {
      if (selected) {
        _selectedToppingIds.add(toppingId);
      } else {
        _selectedToppingIds.remove(toppingId);
      }
    });
  }

  void _incrementQuantity() {
    if (_quantity < _maxQuantity) {
      setState(() {
        _quantity++;
      });
    }
  }

  void _decrementQuantity() {
    if (_quantity > _minQuantity) {
      setState(() {
        _quantity--;
      });
    }
  }

  void _addToOrder() {
    final List<String> selectedNames = _toppings
        .where((t) => _selectedToppingIds.contains(t.id))
        .map((t) => t.name)
        .toList();
    final String toppingText = selectedNames.isEmpty
        ? 'Không topping'
        : selectedNames.join(', ');

    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.coffee_rounded, color: Color(0xFFFFE0B2)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Đã thêm $_quantity x ${widget.drink.name} (Size $_selectedSizeCode • $toppingText) - ${formatVnd(_totalPrice)}',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF4E342E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final CoffeeDrink drink = widget.drink;

    return Scaffold(
      backgroundColor: const Color(0xFFFBF7F4),
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.local_cafe_rounded, color: Color(0xFF4E342E), size: 22),
            SizedBox(width: 8),
            Text(
              'Coffee House',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: Color(0xFF3E2723),
              ),
            ),
          ],
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: const Color(0xFFEDE0D4)),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDrinkHeroCard(drink),
                  const SizedBox(height: 16),
                  _buildSizeSelectionCard(),
                  const SizedBox(height: 16),
                  _buildToppingSelectionCard(),
                  const SizedBox(height: 16),
                  _buildCheckoutCard(),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDrinkHeroCard(CoffeeDrink drink) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(62, 39, 35, 0.08),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Stack(
              children: [
                AspectRatio(
                  aspectRatio: 16 / 10,
                  child: Image.asset(
                    drink.imageAsset,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(62, 39, 35, 0.85),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.local_fire_department_rounded,
                          color: Color(0xFFFBBF24),
                          size: 15,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Best Seller',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        drink.name,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF3E2723),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      formatVnd(_selectedSize.price),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFFB45309),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      color: Color(0xFFF59E0B),
                      size: 18,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${drink.rating}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: Color(0xFF3E2723),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '(${drink.reviewCount} đánh giá)',
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: Color(0xFF8D6E63),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  drink.description,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: Color(0xFF5D4037),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSizeSelectionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(62, 39, 35, 0.06),
            blurRadius: 14,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Chọn kích thước',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF3E2723),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              for (int i = 0; i < _sizes.length; i++) ...[
                if (i > 0) const SizedBox(width: 10),
                Expanded(
                  child: SizeSelectorCard(
                    option: _sizes[i],
                    isSelected: _sizes[i].code == _selectedSizeCode,
                    onTap: () => _selectSize(_sizes[i].code),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildToppingSelectionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(62, 39, 35, 0.06),
            blurRadius: 14,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Topping',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF3E2723),
                ),
              ),
              Text(
                'Chọn nhiều tùy thích',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.brown.shade400,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (final topping in _toppings)
            ToppingTile(
              topping: topping,
              isSelected: _selectedToppingIds.contains(topping.id),
              onChanged: (selected) => _toggleTopping(topping.id, selected),
            ),
        ],
      ),
    );
  }

  Widget _buildCheckoutCard() {
    final bool canDecrement = _quantity > _minQuantity;
    final bool canIncrement = _quantity < _maxQuantity;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(62, 39, 35, 0.08),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Số lượng',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF3E2723),
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Tối đa 10 ly mỗi đơn',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF8D6E63),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _QuantityButton(
                    key: const Key('qty_minus'),
                    icon: Icons.remove_rounded,
                    enabled: canDecrement,
                    onTap: _decrementQuantity,
                  ),
                  Container(
                    constraints: const BoxConstraints(minWidth: 42),
                    alignment: Alignment.center,
                    child: Text(
                      '$_quantity',
                      key: const Key('qty_value'),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF3E2723),
                      ),
                    ),
                  ),
                  _QuantityButton(
                    key: const Key('qty_plus'),
                    icon: Icons.add_rounded,
                    enabled: canIncrement,
                    onTap: _incrementQuantity,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, color: Color(0xFFEDE0D4)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Tổng thanh toán',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF5D4037),
                ),
              ),
              Text(
                formatVnd(_totalPrice),
                key: const Key('total_payment_text'),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFFB45309),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _addToOrder,
              icon: const Icon(Icons.shopping_bag_outlined, size: 20),
              label: const Text(
                'Thêm vào đơn hàng',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4E342E),
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  const _QuantityButton({
    super.key,
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: enabled ? const Color(0xFF6D4C41) : const Color(0xFFEFEBE9),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          size: 20,
          color: enabled ? Colors.white : const Color(0xFFBCAAA4),
        ),
      ),
    );
  }
}
