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

/// Xác định số cột sản phẩm mỗi hàng dựa theo chiều rộng vùng hiển thị.
int calculateProductColumns(double width) {
  if (width < 360) {
    return 1;
  }
  if (width < 600) {
    return 2;
  }
  return 4;
}
