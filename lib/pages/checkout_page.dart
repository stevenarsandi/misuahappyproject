// import 'package:flutter/material.dart';
// import '../services/cart_service.dart';
// import '../utils/invoice_generator.dart';
// import '../services/transaction_service.dart';
// import 'package:intl/intl.dart';
// import '../models/invoice_data.dart';
// import 'invoice_preview_page.dart';

// class CheckoutPage extends StatefulWidget {
//   @override
//   State<CheckoutPage> createState() => _CheckoutPageState();
// }

// class _CheckoutPageState extends State<CheckoutPage> {
//   final customer = TextEditingController();
//   final discount = TextEditingController();
//   final note = TextEditingController();

//   int get finalTotal {
//     final disc = int.tryParse(discount.text) ?? 0;
//     return CartService.total - disc;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Checkout')),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Expanded(
//               child: ListView(
//                 children: CartService.items.map((e) {
//                   return ListTile(
//                     title: Text(e.name),
//                     trailing: Text('Rp ${e.subtotal}'),
//                   );
//                 }).toList(),
//               ),
//             ),
//             TextField(
//               controller: customer,
//               decoration: const InputDecoration(labelText: 'Nama Pelanggan'),
//             ),
//             TextField(
//               controller: discount,
//               decoration:
//                   const InputDecoration(labelText: 'Diskon (Rp)'),
//               keyboardType: TextInputType.number,
//             ),
//             TextField(
//               controller: note,
//               decoration: const InputDecoration(labelText: 'Catatan'),
//             ),
//             const SizedBox(height: 12),
//             Text(
//               'Total Bayar: Rp $finalTotal',
//               style:
//                   const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 12),
//             ElevatedButton(
//               onPressed: () async {
//                 final invoice = await InvoiceGenerator.generate();

//                 await TransactionService.saveTransaction(
//                   invoice: invoice,
//                   customer: customer.text,
//                   note: note.text,
//                   discount: int.tryParse(discount.text) ?? 0,
//                   total: finalTotal,
//                   items: List.from(CartService.items),
//                 );

//                 final data = InvoiceData(
//                   invoice: invoice,
//                   date: DateFormat('dd/MM/yyyy HH:mm').format(DateTime.now()),
//                   customer: customer.text,
//                   discount: int.tryParse(discount.text) ?? 0,
//                   total: finalTotal,
//                   items: List.from(CartService.items),
//                 );

//                 CartService.clear();

//                 Navigator.pushReplacement(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => InvoicePreviewPage(data: data),
//                   ),
//                 );
//               },
//               child: const Text('Bayar & Preview Nota'),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }