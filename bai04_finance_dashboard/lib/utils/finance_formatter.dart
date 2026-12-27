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

String formatSignedTransactionAmount(int amount, {required bool isIncome}) {
  final String formatted = formatVnd(amount);
  return isIncome ? '+$formatted' : '-$formatted';
}
