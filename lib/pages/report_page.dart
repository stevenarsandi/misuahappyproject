import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transaction_model.dart';
import '../services/transaction_service.dart';
import 'report_detail_page.dart';

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  List<TransactionModel> transactions = [];
  List<TransactionModel> filteredTransactions = [];

  DateTime? selectedDate;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final data = await TransactionService.getAll();
    setState(() {
      transactions = data;
      filteredTransactions = data;
    });
  }

  void filterByDate(DateTime date) {
    setState(() {
      selectedDate = date;
      filteredTransactions = transactions.where((trx) {
        DateTime trxDate = DateTime.parse(trx.date);
        return trxDate.year == date.year &&
            trxDate.month == date.month &&
            trxDate.day == date.day;
      }).toList();
    });
  }

  void clearFilter() {
    setState(() {
      selectedDate = null;
      filteredTransactions = transactions;
    });
  }

  int get totalHarian {
    return filteredTransactions.fold(
        0, (sum, item) => sum + item.total);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Laporan Penjualan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(2020),
                lastDate: DateTime(2100),
              );

              if (picked != null) {
                filterByDate(picked);
              }
            },
          ),
          if (selectedDate != null)
            IconButton(
              icon: const Icon(Icons.clear),
              onPressed: clearFilter,
            )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (selectedDate != null)
              Text(
                'Filter: ${DateFormat('dd/MM/yyyy').format(selectedDate!)}',
                style: const TextStyle(
                    fontWeight: FontWeight.bold),
              ),

            const SizedBox(height: 10),

            Expanded(
              child: filteredTransactions.isEmpty
                  ? const Center(
                      child: Text('Belum ada transaksi'),
                    )
                  : ListView.builder(
                      itemCount:
                          filteredTransactions.length,
                      itemBuilder: (context, index) {
                        final trx =
                            filteredTransactions[index];

                        final formattedDate =
                            DateFormat(
                                    'dd/MM/yyyy HH:mm')
                                .format(DateTime.parse(
                                    trx.date));

                        return Card(
                          child: ListTile(
                            title:
                                Text('Rp ${trx.total}'),
                            subtitle:
                                Text(formattedDate),
                            trailing: const Icon(
                                Icons.arrow_forward_ios),
                            onTap: () async {
                              final result =
                                  await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      ReportDetailPage(
                                    transaction: trx,
                                  ),
                                ),
                              );

                              if (result == true) {
                                loadData();
                              }
                            },
                          ),
                        );
                      },
                    ),
            ),

            const Divider(),

            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'Total Penjualan Hari ini: Rp $totalHarian',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}