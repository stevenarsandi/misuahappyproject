// import 'package:flutter/material.dart';
// import 'package:printing/printing.dart';

// import '../models/invoice_data.dart';
// import '../utils/invoice_pdf.dart';

// class InvoicePreviewPage extends StatelessWidget {
//   final InvoiceData data;

//   const InvoicePreviewPage({super.key, required this.data});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Preview Nota'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.print),
//             onPressed: () async {
//               final pdf = InvoicePdf.generate(data);
//               await Printing.layoutPdf(
//                 onLayout: (format) async => pdf.save(),
//               );
//             },
//           )
//         ],
//       ),
//       body: PdfPreview(
//         build: (format) => InvoicePdf.generate(data).save(),
//       ),
//     );
//   }
// }