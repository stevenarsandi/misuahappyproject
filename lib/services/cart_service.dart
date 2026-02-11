// import '../models/cart_item.dart';

// class CartService {
//   static final List<CartItem> items = [];

//   static void addItem(CartItem item) {
//     final index = items.indexWhere((e) => e.productId == item.productId);
//     if (index >= 0) {
//       items[index].qty++;
//     } else {
//       items.add(item);
//     }
//   }

//   static void removeItem(CartItem item) {
//     items.remove(item);
//   }

//   static int get total =>
//       items.fold(0, (sum, item) => sum + item.subtotal);

//   static void clear() {
//     items.clear();
//   }
// }