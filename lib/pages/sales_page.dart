import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../models/cart_item.dart';
import 'cart_page.dart';
import 'dart:io';

class SalesPage extends StatefulWidget {
  final List<Product> products;
  final List<CartItem>? initialCart;
  final int? editTransactionId;
  
  const SalesPage({
  super.key,
  required this.products,
  this.initialCart,
  this.editTransactionId,
});

  @override
  State<SalesPage> createState() => _SalesPageState();
}

class _SalesPageState extends State<SalesPage> {
  final List<CartItem> cart = [];
  

  void addProduct(Product p) {
    final index = cart.indexWhere((c) => c.product.id == p.id);
    if (index >= 0) {
      cart[index].qty++;
    } else {
      cart.add(CartItem(product: p));
    }
    setState(() {});
  }

  void decreaseProduct(CartItem item) {
    if (item.qty > 1) {
      item.qty--;
    } else {
      cart.remove(item);
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Penjualan'),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: cart.isEmpty
                    ? null
                    : () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CartPage(cart: cart),
                          ),
                        );
                        setState(() {});
                      },
              ),
              if (cart.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: CircleAvatar(
                    radius: 10,
                    backgroundColor: Colors.red,
                    child: Text(
                      cart.length.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
            ],
          )
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: .85,
        ),
        itemCount: widget.products.length,
        itemBuilder: (context, i) {
          final p = widget.products[i];
          return Card(
            elevation: 3,
            child: InkWell(
              onTap: () => addProduct(p),
              child: Column(
                children: [
                  Expanded(
                    child: p.image != null
                        ? Image.file(
                            File(p.image!),
                            fit: BoxFit.cover,
                          )
                        : const Icon(Icons.fastfood, size: 50),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      children: [
                        Text(p.name,
                            style:
                                const TextStyle(fontWeight: FontWeight.bold)),
                        Text('Rp ${p.price}'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
