import 'package:flutter/material.dart';
import '../services/close_cashier_service.dart';

class CloseCashierPage extends StatefulWidget {
  @override
  State<CloseCashierPage> createState() => _CloseCashierPageState();
}

class _CloseCashierPageState extends State<CloseCashierPage> {
  Map<String, int>? summary;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final data = await CloseCashierService.getTodaySummary();
    setState(() => summary = data);
  }

  @override
  Widget build(BuildContext context) {
    if (summary == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Tutup Kasir')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _item('Total Transaksi', summary!['transaction']!),
            _item('Pendapatan', summary!['income']!),
            _item('Pengeluaran', summary!['expense']!),
            const Divider(height: 32),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () async {
                await CloseCashierService.closeToday();
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Kasir berhasil ditutup')),
                );
                Navigator.pop(context);
              },
              child: const Text('TUTUP KASIR'),
            )
          ],
        ),
      ),
    );
  }

  Widget _item(String label, int value) {
    return ListTile(
      title: Text(label),
      trailing: Text(
        'Rp $value',
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}