class DrinkSizeOption {
  final String code;
  final String label;
  final int price;

  const DrinkSizeOption({
    required this.code,
    required this.label,
    required this.price,
  });

  static const List<DrinkSizeOption> defaults = [
    DrinkSizeOption(code: 'S', label: 'Size S', price: 35000),
    DrinkSizeOption(code: 'M', label: 'Size M', price: 45000),
    DrinkSizeOption(code: 'L', label: 'Size L', price: 55000),
  ];
}

class ToppingOption {
  final String id;
  final String name;
  final int price;

  const ToppingOption({
    required this.id,
    required this.name,
    required this.price,
  });

  static const List<ToppingOption> defaults = [
    ToppingOption(id: 'pearl', name: 'Trân châu', price: 5000),
    ToppingOption(id: 'cheese', name: 'Kem cheese', price: 10000),
    ToppingOption(id: 'espresso', name: 'Thêm shot Espresso', price: 15000),
  ];
}

class CoffeeDrink {
  final String name;
  final String description;
  final String imageAsset;
  final double rating;
  final int reviewCount;

  const CoffeeDrink({
    required this.name,
    required this.description,
    required this.imageAsset,
    required this.rating,
    required this.reviewCount,
  });

  static const CoffeeDrink caramelMacchiato = CoffeeDrink(
    name: 'Caramel Macchiato',
    description: 'Espresso kết hợp cùng sữa tươi và caramel thơm ngọt.',
    imageAsset: 'assets/images/caramel_macchiato.jpg',
    rating: 4.8,
    reviewCount: 180,
  );
}
