class BookingPriceSummary {
  final int subtotal;
  final int extraDiscountAmount;
  final int totalPrice;
  final bool hasLongStayDiscount;

  const BookingPriceSummary({
    required this.subtotal,
    required this.extraDiscountAmount,
    required this.totalPrice,
    required this.hasLongStayDiscount,
  });
}

class BookingCalculator {
  static const int longStayMinNights = 5;
  static const double longStayDiscountRate = 0.10;

  static BookingPriceSummary calculate({
    required int pricePerNight,
    required int numberOfNights,
  }) {
    final int subtotal = pricePerNight * numberOfNights;
    final bool hasLongStayDiscount = numberOfNights >= longStayMinNights;
    final int extraDiscountAmount = hasLongStayDiscount
        ? (subtotal * longStayDiscountRate).round()
        : 0;
    final int totalPrice = subtotal - extraDiscountAmount;

    return BookingPriceSummary(
      subtotal: subtotal,
      extraDiscountAmount: extraDiscountAmount,
      totalPrice: totalPrice,
      hasLongStayDiscount: hasLongStayDiscount,
    );
  }
}

String formatVnd(int amount) {
  final bool isNegative = amount < 0;
  final String digits = amount.abs().toString();
  final StringBuffer buffer = StringBuffer();

  for (int i = 0; i < digits.length; i++) {
    final int remaining = digits.length - i;
    buffer.write(digits[i]);
    if (remaining > 1 && remaining % 3 == 1) {
      buffer.write('.');
    }
  }

  return '${isNegative ? '-' : ''}${buffer.toString()} đ';
}
