import 'package:flutter/material.dart';
import 'package:misua_happy_pos/pages/sales_page.dart';
import '../pages/login_page.dart';
import '../services/auth_service.dart';
import '../pages/product_page.dart';
import '../pages/report_page.dart';
import '../services/product_service.dart';
import '../models/product_model.dart';

class AppDrawer extends StatelessWidget {
  final Map<String, dynamic> user;

  const AppDrawer({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final role = user['role']; // admin / kasir

    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              color: Colors.deepOrange,
            ),
            accountName: Text(user['username']),
            accountEmail: Text('Role: $role'),
            currentAccountPicture: const CircleAvatar(
              child: Icon(Icons.store, size: 30),
            ),
          ),

          _item(context, Icons.dashboard, 'Dashboard', () {
            // nanti isi
          }),

          if (role == 'admin' || role == 'kasir')
            _item(context, Icons.restaurant_menu, 'Produk', () {
               Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProductPage()),
              );
            }),

          if (role == 'admin' || role == 'kasir')
            _item(context, Icons.shopping_cart, 'Penjualan', () async {
              final List<Product> products = await ProductService.getAll();

              if (!context.mounted) return;

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SalesPage(products: products),
                ),
              );
              if (products.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Produk masih kosong')),
              );
              return;
}
            }),

          if (role == 'admin')
            _item(context, Icons.people, 'Pelanggan', () {}),

          if (role == 'admin')
            _item(context, Icons.bar_chart, 'Laporan Harian', () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ReportPage()),
              );
            }),

          if (role == 'admin')
            _item(context, Icons.money_off, 'Pengeluaran', () {}),

          const Spacer(),

          _item(context, Icons.settings, 'Profil Toko', () {}),

          _item(context, Icons.logout, 'Logout', () async {
            await AuthService.logout();
            if (!context.mounted) return;
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => LoginPage()),
            );
          }),
        ],
      ),
    );
  }

  Widget _item(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }
}