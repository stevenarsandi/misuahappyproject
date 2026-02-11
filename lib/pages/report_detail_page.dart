import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transaction_model.dart';
import '../services/transaction_service.dart';
import 'sales_page.dart';
import '../models/cart_item.dart';
import '../models/product_model.dart';

class ReportDetailPage extends StatefulWidget {
  final TransactionModel transaction;

  const ReportDetailPage({
    super.key,
    required this.transaction,
  });

  @override
  State<ReportDetailPage> createState() =>
      _ReportDetailPageState();
}

class _ReportDetailPageState
    extends State<ReportDetailPage> {
  List<Map<String, dynamic>> items = [];

  @override
  void initState() {
    super.initState();
    loadItems();
  }

  Future<void> loadItems() async {
    final result =
        await TransactionService.getItems(widget.transaction.id!);

    setState(() {
      items = result;
    });
  }

  Future<void> _confirmDelete() async {
    final confirm = await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Konfirmasi'),
        content: const Text(
            'Apakah yakin transaksi akan dihapus?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await TransactionService.delete(widget.transaction.id!);
      Navigator.pop(context, true);
    }
  }

  Future<void> _editTransaction() async {
    // List<CartItem> cart = items.map((e) {
    //   return CartItem(
    //     product: Product(
    //       id: 0,
    //       name: e['product_name'],
    //       price: e['price'],
    //     ),
    //     qty: e['qty'],
    //   );
    // }).toList();
    final items =
      await TransactionService.getItems(widget.transaction.id!);

    List<CartItem> cart = items.map((e) {
      return CartItem(
        product: Product(
          id: 0,
          name: e['product_name'],
          price: e['price'],
        ),
        qty: e['qty'],
      );
    }).toList();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => SalesPage(
          products: [], // isi sesuai produk kamu
          initialCart: cart,
          editTransactionId: widget.transaction.id,
        ),
      ),
    );

    // Navigator.push(
    //   context,
    //   MaterialPageRoute(
    //     builder: (_) => SalesPage(
    //       products: [],
    //       initialCart: cart,
    //       editTransactionId: widget.transaction.id,
    //     ),
    //   ),
    // );
  }

  @override
  Widget build(BuildContext context) {
    final formattedDate =
        DateFormat('dd/MM/yyyy HH:mm')
            .format(DateTime.parse(widget.transaction.date));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Transaksi'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: _editTransaction,
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: _confirmDelete,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text('Tanggal: $formattedDate'),
            const SizedBox(height: 10),
            Text('Total: Rp ${widget.transaction.total}'),
            Text('Bayar: Rp ${widget.transaction.pay}'),
            Text('Kembalian: Rp ${widget.transaction.change}'),
            const Divider(),
            const Text(
              'Item:',
              style:
                  TextStyle(fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (_, i) {
                  final item = items[i];
                  return ListTile(
                    title:
                        Text(item['product_name']),
                    subtitle: Text(
                        'Rp ${item['price']} x ${item['qty']}'),
                    trailing: Text(
                        'Rp ${item['subtotal']}'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}