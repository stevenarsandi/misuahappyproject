import 'product_model.dart';

class CartItem {
  final Product product;
  int qty;
  String? note;

  CartItem({
    required this.product,
    this.qty = 1,
    this.note,
  });

  int get subtotal => product.price * qty;
}