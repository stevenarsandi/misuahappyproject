import 'cart_item.dart';

class InvoiceData {
  final String invoice;
  final String date;
  final String customer;
  final int discount;
  final int total;
  final List<CartItem> items;

  InvoiceData({
    required this.invoice,
    required this.date,
    required this.customer,
    required this.discount,
    required this.total,
    required this.items,
  });
}