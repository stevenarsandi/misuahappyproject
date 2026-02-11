// import 'package:flutter/material.dart';
// import '../models/cart_item.dart';
// import 'receipt_page.dart';
// import '../services/transaction_service.dart';
// import '../models/transaction_model.dart';

// class PaymentPage extends StatefulWidget {
//   final List<CartItem> cart;
//   final int total;
//   final String note;
//   final int? editTransactionId;

//   const PaymentPage({
//     super.key,
//     required this.cart,
//     required this.total,
//     required this.note,
//     this.editTransactionId,
//   });

//   @override
//   State<PaymentPage> createState() => _PaymentPageState();
// }

// class _PaymentPageState extends State<PaymentPage> {
//   final TextEditingController pay = TextEditingController();
//   int change = 0;

//   @override
//   void initState() {
//     super.initState();

//     // 💡 otomatis isi sesuai total saat halaman dibuka
//     pay.text = widget.total.toString();
//     change = 0;

//     pay.addListener(_calculateChange);
//   }

//   void _calculateChange() {
//     final bayar = int.tryParse(pay.text) ?? 0;

//     setState(() {
//       if (bayar >= widget.total) {
//         change = bayar - widget.total;
//       } else {
//         change = 0;
//       }
//     });
//   }

//   bool get isValidPayment {
//     final bayar = int.tryParse(pay.text) ?? 0;
//     return bayar >= widget.total && bayar > 0;
//   }

//   Future<void> _processPayment() async {
//     final bayar = int.tryParse(pay.text) ?? 0;
      
//     if (bayar <= 0) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Uang tidak boleh 0')),
//       );
//       return;
//     }

//     if (bayar < widget.total) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Uang kurang dari total')),
//       );
//       return;
//     }

//      // 🔥 SIMPAN KE DATABASE
//     await TransactionService.insert(
//       TransactionModel(
//         date: DateTime.now().toIso8601String(),
//         total: widget.total,
//         pay: bayar,
//         change: change,
//       ),
//     );

//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text('Pembayaran berhasil'),
//         backgroundColor: Colors.green,
//       ),
//     );

//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(
//         builder: (_) => ReceiptPage(
//           cart: widget.cart,
//           total: widget.total,
//           pay: bayar,
//           change: change,
//           discount: 0,
//           note: widget.note,
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     pay.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final bayar = int.tryParse(pay.text) ?? 0;

//     return Scaffold(
//       appBar: AppBar(title: const Text('Pembayaran')),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             Text(
//               'Total: Rp ${widget.total}',
//               style: const TextStyle(
//                   fontSize: 20, fontWeight: FontWeight.bold),
//             ),

//             const SizedBox(height: 20),

//             TextField(
//               controller: pay,
//               keyboardType: TextInputType.number,
//               decoration: const InputDecoration(
//                 labelText: 'Bayar',
//                 border: OutlineInputBorder(),
//               ),
//             ),

//             const SizedBox(height: 10),

//             Text(
//               'Kembalian: Rp $change',
//               style: const TextStyle(fontSize: 16),
//             ),

//             if (bayar < widget.total)
//               const Padding(
//                 padding: EdgeInsets.only(top: 6),
//                 child: Text(
//                   'Uang belum cukup',
//                   style: TextStyle(color: Colors.red, fontSize: 12),
//                 ),
//               ),

//             const Spacer(),

//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: isValidPayment ? _processPayment : null,
//                 child: const Text('BAYAR'),
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import 'receipt_page.dart';
import '../services/transaction_service.dart';
import '../models/transaction_model.dart';

class PaymentPage extends StatefulWidget {
  final List<CartItem> cart;
  final int total;
  final String note;
  final int? editTransactionId;

  const PaymentPage({
    super.key,
    required this.cart,
    required this.total,
    required this.note,
    this.editTransactionId,
  });

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final TextEditingController pay = TextEditingController();
  int change = 0;

  @override
  void initState() {
    super.initState();

    // 🔥 otomatis isi sesuai total
    pay.text = widget.total.toString();
    change = 0;

    pay.addListener(_calculateChange);
  }

  void _calculateChange() {
    final bayar = int.tryParse(pay.text) ?? 0;

    setState(() {
      if (bayar >= widget.total) {
        change = bayar - widget.total;
      } else {
        change = 0;
      }
    });
  }

  bool get isValidPayment {
    final bayar = int.tryParse(pay.text) ?? 0;
    return bayar >= widget.total && bayar > 0;
  }

  Future<void> _processPayment() async {
    final bayar = int.tryParse(pay.text) ?? 0;

    if (bayar <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Uang tidak boleh 0')),
      );
      return;
    }

    if (bayar < widget.total) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Uang kurang dari total')),
      );
      return;
    }

    final trx = TransactionModel(
      id: widget.editTransactionId,
      date: DateTime.now().toIso8601String(),
      total: widget.total,
      pay: bayar,
      change: change,
    );

    int trxId;

    // 🔥 CEK EDIT ATAU INSERT
    if (widget.editTransactionId == null) {
      // TRANSAKSI BARU
      trxId = await TransactionService.insert(trx);
    } else {
      // UPDATE TRANSAKSI
      await TransactionService.update(trx);

      // hapus item lama
      await TransactionService.deleteItems(widget.editTransactionId!);

      trxId = widget.editTransactionId!;
    }

    // 🔥 SIMPAN ITEM TRANSAKSI
    for (var item in widget.cart) {
      await TransactionService.insertItem(trxId, {
        'product_name': item.product.name,
        'price': item.product.price,
        'qty': item.qty,
        'subtotal': item.subtotal,
      });
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(widget.editTransactionId == null
            ? 'Pembayaran berhasil'
            : 'Transaksi berhasil diupdate'),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ReceiptPage(
          cart: widget.cart,
          total: widget.total,
          pay: bayar,
          change: change,
          discount: 0,
          note: widget.note,
        ),
      ),
    );
  }

  @override
  void dispose() {
    pay.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bayar = int.tryParse(pay.text) ?? 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.editTransactionId == null
            ? 'Pembayaran'
            : 'Update Pembayaran'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'Total: Rp ${widget.total}',
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: pay,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Bayar',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'Kembalian: Rp $change',
              style: const TextStyle(fontSize: 16),
            ),

            if (bayar < widget.total)
              const Padding(
                padding: EdgeInsets.only(top: 6),
                child: Text(
                  'Uang belum cukup',
                  style: TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isValidPayment ? _processPayment : null,
                child: Text(widget.editTransactionId == null
                    ? 'BAYAR'
                    : 'UPDATE'),
              ),
            )
          ],
        ),
      ),
    );
  }
}