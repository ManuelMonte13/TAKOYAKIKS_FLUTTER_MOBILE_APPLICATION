import 'product.dart';

class CartLine {
  final Product product;
  int qty;
  final Map<String, double> extras;
  CartLine(this.product, this.qty, [Map<String, double>? extras])
      : extras = extras ?? {};
  double get total =>
      (product.price + extras.values.fold<double>(0, (a, b) => a + b)) * qty;
}
