// import 'package:pdf/widgets.dart' as pw;
// import 'package:pdf/pdf.dart';
// import '../models/invoice_data.dart';

// class InvoicePdf {
//   static pw.Document generate(InvoiceData data) {
//     final pdf = pw.Document();

//     pdf.addPage(
//       pw.Page(
//         pageFormat: PdfPageFormat.roll80,
//         build: (context) {
//           return pw.Column(
//             crossAxisAlignment: pw.CrossAxisAlignment.start,
//             children: [
//               pw.Center(
//                 child: pw.Text(
//                   'MISUA HAPPY',
//                   style: pw.TextStyle(
//                     fontSize: 18,
//                     fontWeight: pw.FontWeight.bold,
//                   ),
//                 ),
//               ),
//               pw.Center(child: pw.Text('Nota Penjualan')),
//               pw.Divider(),

//               pw.Text('No Nota : ${data.invoice}'),
//               pw.Text('Tanggal : ${data.date}'),
//               pw.Text('Pelanggan : ${data.customer}'),
//               pw.Divider(),

//               ...data.items.map((e) => pw.Row(
//                     mainAxisAlignment:
//                         pw.MainAxisAlignment.spaceBetween,
//                     children: [
//                       pw.Expanded(child: pw.Text('${e.name} x${e.qty}')),
//                       pw.Text('Rp ${e.subtotal}'),
//                     ],
//                   )),

//               pw.Divider(),
//               pw.Text('Diskon : Rp ${data.discount}'),
//               pw.Text(
//                 'TOTAL : Rp ${data.total}',
//                 style: pw.TextStyle(
//                     fontSize: 14,
//                     fontWeight: pw.FontWeight.bold),
//               ),
//               pw.SizedBox(height: 8),
//               pw.Center(child: pw.Text('Terima kasih 🙏')),
//             ],
//           );
//         },
//       ),
//     );

//     return pdf;
//   }
// }