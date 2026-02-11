import 'package:flutter/material.dart';
import '../models/cart_item.dart';

class ReceiptPage extends StatelessWidget {
  final List<CartItem> cart;
  final int total;
  final int pay;
  final int change;
  final int discount;
  final String note;

  const ReceiptPage({
    super.key,
    required this.cart,
    required this.total,
    required this.pay,
    required this.change,
    required this.discount,
    required this.note,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nota')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'MISUA HAPPY',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            Expanded(
              child: ListView(
                children: cart.map((c) {
                  return ListTile(
                    title: Text(c.product.name),
                    trailing: Text('${c.qty} x ${c.product.price}'),
                    subtitle: Text('Rp ${c.subtotal}'),
                  );
                }).toList(),
              ),
            ),
            const Divider(),
            Text(
              'TOTAL: Rp $total',
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.popUntil(
                context,
                (route) => route.isFirst,
              ),
              child: const Text('Selesai'),
            )
          ],
        ),
      ),
    );
  }
}