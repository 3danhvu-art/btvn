import '../models/coffee_order_models.dart';

class CoffeePriceCalculator {
  static int calculateToppingsPrice(
    List<ToppingOption> allToppings,
    Set<String> selectedToppingIds,
  ) {
    int total = 0;
    for (final topping in allToppings) {
      if (selectedToppingIds.contains(topping.id)) {
        total += topping.price;
      }
    }
    return total;
  }

  static int calculateTotalPrice({
    required int sizePrice,
    required int toppingPrice,
    required int quantity,
  }) {
    return (sizePrice + toppingPrice) * quantity;
  }
}

String formatVnd(int amount) {
  final String digits = amount.abs().toString();
  final StringBuffer buffer = StringBuffer();

  for (int i = 0; i < digits.length; i++) {
    final int remaining = digits.length - i;
    buffer.write(digits[i]);
    if (remaining > 1 && remaining % 3 == 1) {
      buffer.write('.');
    }
  }

  return '${amount < 0 ? '-' : ''}${buffer.toString()} đ';
}
