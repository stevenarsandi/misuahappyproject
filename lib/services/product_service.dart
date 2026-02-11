import '../database/db_helper.dart';
import '../models/product_model.dart';

class ProductService {
  // static Future<List<Product>> getAll() async {
  //   final db = await DBHelper.db;
  //   final res = await db.query('products', orderBy: 'id DESC');
  //   return res.map((e) => Product.fromMap(e)).toList();
   static Future<List<Product>> getAll() async {
    final db = await DBHelper.db;
    final res = await db.query('products');
    return res.map((e) => Product.fromMap(e)).toList();
  }

  static Future<void> add(Product p) async {
    final db = await DBHelper.db;
    await db.insert('products', p.toMap());
  }

  static Future<void> update(Product p) async {
    final db = await DBHelper.db;
    await db.update(
      'products',
      p.toMap(),
      where: 'id=?',
      whereArgs: [p.id],
    );
  }

  static Future<void> delete(int id) async {
    final db = await DBHelper.db;
    await db.delete('products', where: 'id=?', whereArgs: [id]);
  }
}