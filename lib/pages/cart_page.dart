import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import 'payment_page.dart';

class CartPage extends StatefulWidget {
  final List<CartItem> cart;
  const CartPage({super.key, required this.cart});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  int discount = 0;
  final note = TextEditingController();

  int get total {
    final sub = widget.cart.fold(0, (s, i) => s + i.subtotal);
    return sub - discount;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: widget.cart.length,
              itemBuilder: (context, i) {
                final item = widget.cart[i];
                return Card(
                  child: ListTile(
                    title: Text(item.product.name),
                    subtitle: Text('Rp ${item.subtotal}'),
                    leading: IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: () {
                        setState(() {
                          if (item.qty > 1) {
                            item.qty--;
                          } else {
                            widget.cart.remove(item);
                          }
                        });
                      },
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(item.qty.toString()),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () {
                            setState(() => item.qty++);
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() => widget.cart.remove(item));
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Diskon (Rp)',
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (v) {
                    discount = int.tryParse(v) ?? 0;
                    setState(() {});
                  },
                ),
                TextField(
                  controller: note,
                  decoration:
                      const InputDecoration(labelText: 'Catatan'),
                ),
                const SizedBox(height: 12),
                Text('TOTAL: Rp $total',
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: widget.cart.isEmpty
                      ? null
                      : () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PaymentPage(
                                cart: widget.cart,
                                total: total,
                                note: note.text,
                              ),
                            ),
                          );
                        },
                  child: const Text('Lanjut Pembayaran'),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}