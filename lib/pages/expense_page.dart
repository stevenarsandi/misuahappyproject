import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/expense_service.dart';
import '../models/expense_model.dart';

class ExpensePage extends StatefulWidget {
  const ExpensePage({super.key});

  @override
  State<ExpensePage> createState() => _ExpensePageState();
}

class _ExpensePageState extends State<ExpensePage> {
  final title = TextEditingController();
  final amount = TextEditingController();
  final note = TextEditingController();
  DateTime date = DateTime.now();
  List<ExpenseModel> data = [];

  void load() async {
    final d = DateFormat('yyyy-MM-dd').format(date);
    data = await ExpenseService.byDate(d);
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  @override
  Widget build(BuildContext context) {
    final total = ExpenseService.total(data);

    return Scaffold(
      appBar: AppBar(title: const Text('Pengeluaran')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Tambah Pengeluaran'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: title, decoration: const InputDecoration(labelText: 'Judul')),
                TextField(controller: amount, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Jumlah')),
                TextField(controller: note, decoration: const InputDecoration(labelText: 'Catatan')),
              ],
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
              ElevatedButton(
                child: const Text('Simpan'),
                onPressed: () async {
                  await ExpenseService.add(
                    date: DateFormat('yyyy-MM-dd').format(date),
                    title: title.text,
                    amount: int.parse(amount.text),
                    note: note.text,
                  );
                  title.clear();
                  amount.clear();
                  note.clear();
                  Navigator.pop(context);
                  load();
                },
              )
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              DateFormat('dd MMM yyyy').format(date),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: data.length,
              itemBuilder: (_, i) {
                final e = data[i];
                return ListTile(
                  title: Text(e.title),
                  subtitle: Text(e.note),
                  trailing: Text('Rp ${e.amount}'),
                );
              },
            ),
          ),

          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.red.shade50,
            child: Row(
              children: [
                const Text('TOTAL PENGELUARAN'),
                const Spacer(),
                Text(
                  'Rp $total',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}