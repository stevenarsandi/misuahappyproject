import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/product_model.dart';

class ProductFormPage extends StatefulWidget {
  final Product? product;
  final Function(Product) onSave;

  const ProductFormPage({
    super.key,
    this.product,
    required this.onSave,
  });

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final name = TextEditingController();
  final price = TextEditingController();
  File? image;

  @override
  void initState() {
    super.initState();
    if (widget.product != null) {
      name.text = widget.product!.name;
      price.text = widget.product!.price.toString();
      if (widget.product!.image != null) {
        image = File(widget.product!.image!);
      }
    }
  }

  Future<void> pickImage() async {
    final img = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (img != null) setState(() => image = File(img.path));
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.product == null ? 'Tambah Produk' : 'Edit Produk',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            GestureDetector(
              onTap: pickImage,
              child: Container(
                height: 120,
                width: 120,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: image != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(image!, fit: BoxFit.cover),
                      )
                    : const Icon(Icons.camera_alt, size: 40),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: name,
              decoration: const InputDecoration(
                labelText: 'Nama Produk',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: price,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Harga',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                final p = Product(
                  id: widget.product?.id,
                  name: name.text,
                  price: int.parse(price.text),
                  image: image?.path,
                );
                widget.onSave(p);
                Navigator.pop(context);
              },
              child: const Text('Simpan'),
            )
          ],
        ),
      ),
    );
  }
}