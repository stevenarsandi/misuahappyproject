import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/transaction_model.dart';

class TransactionService {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;

    _db = await openDatabase(
      join(await getDatabasesPath(), 'pos.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE transactions (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            date TEXT,
            total INTEGER,
            pay INTEGER,
            change INTEGER
          )
        ''');

        await db.execute('''
          CREATE TABLE transaction_items (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            transaction_id INTEGER,
            product_name TEXT,
            price INTEGER,
            qty INTEGER,
            subtotal INTEGER
          )
        ''');
      },
    );

    return _db!;
  }

  // INSERT transaksi
  static Future<int> insert(TransactionModel trx) async {
    final db = await database;
    return await db.insert('transactions', trx.toMap());
  }

  // UPDATE transaksi
  static Future<void> update(TransactionModel trx) async {
    final db = await database;
    await db.update(
      'transactions',
      trx.toMap(),
      where: 'id = ?',
      whereArgs: [trx.id],
    );
  }

  // DELETE transaksi + itemnya
  static Future<void> delete(int id) async {
    final db = await database;

    await db.delete(
      'transaction_items',
      where: 'transaction_id = ?',
      whereArgs: [id],
    );

    await db.delete(
      'transactions',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Ambil semua transaksi
  static Future<List<TransactionModel>> getAll() async {
    final db = await database;
    final result = await db.query(
      'transactions',
      orderBy: 'date DESC',
    );

    return result.map((e) => TransactionModel.fromMap(e)).toList();
  }

  // Insert item transaksi
  static Future<void> insertItem(
      int trxId, Map<String, dynamic> item) async {
    final db = await database;
    await db.insert('transaction_items', {
      'transaction_id': trxId,
      ...item,
    });
  }

  // Hapus semua item berdasarkan transaksi
  static Future<void> deleteItems(int trxId) async {
    final db = await database;
    await db.delete(
      'transaction_items',
      where: 'transaction_id = ?',
      whereArgs: [trxId],
    );
  }

  // Ambil item transaksi
  static Future<List<Map<String, dynamic>>> getItems(
      int trxId) async {
    final db = await database;
    return await db.query(
      'transaction_items',
      where: 'transaction_id = ?',
      whereArgs: [trxId],
    );
  }
}