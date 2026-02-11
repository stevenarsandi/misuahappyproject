import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';
import '../widgets/product_card.dart';
import 'product_form_page.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  List<Product> products = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    products = await ProductService.getAll();
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produk')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => ProductFormPage(
              onSave: (p) async {
                await ProductService.add(p);
                await load();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Produk ditambahkan')),
                );
              },
            ),
          );
        },
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: products.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, i) {
                final p = products[i];
                return ProductCard(
                  product: p,
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (_) => ProductFormPage(
                        product: p,
                        onSave: (newP) async {
                          await ProductService.update(newP);
                          await load();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('Produk diperbarui')),
                          );
                        },
                      ),
                    );
                  },
                  onDelete: () async {
                    // 1. Tampilkan dialog konfirmasi dan simpan hasilnya
                    bool confirm = await showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text('Konfirmasi Hapus'),
                          content: Text('Apakah Anda yakin ingin menghapus ini?'), // Menampilkan nama produk lebih user-friendly
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false), // Tutup dan kirim false
                              child: const Text('BATAL'),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, true), // Tutup dan kirim true
                              style: TextButton.styleFrom(foregroundColor: Colors.red),
                              child: const Text('HAPUS'),
                            ),
                          ],
                        );
                      },
                    ) ?? false; // Jika user klik di luar dialog, default ke false

                    // 2. Jika user menekan tombol Hapus (confirm == true)
                    if (confirm) {
                      await ProductService.delete(p.id!);
                      await load();
                      
                      if (context.mounted) { // Memastikan widget masih ada di screen
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Produk berhasil dihapus')),
                        );
                      }
                    }
                  },
                );
              },
            ),
    );
  }
}