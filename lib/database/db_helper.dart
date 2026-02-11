import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> get db async {
    _db ??= await _initDb();
    return _db!;
  }

  static Future<Database> _initDb() async {
    final path = join(await getDatabasesPath(), 'misua_happy_pos.db');
    return openDatabase(path, version: 1, onCreate: _onCreate);
  }

  static Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE products(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        price INTEGER,
        image TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE customers(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT
      )
    ''');
    
      await db.execute('''
      CREATE TABLE cashier_closings(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date TEXT,
        total_transaction INTEGER,
        total_income INTEGER,
        total_expense INTEGER,
        closed_at TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE transactions(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        invoice TEXT,
        date TEXT,
        customer_name TEXT,
        note TEXT,
        discount INTEGER,
        extra INTEGER,
        total INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE transaction_items(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        transaction_id INTEGER,
        product_name TEXT,
        price INTEGER,
        qty INTEGER,
        subtotal INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE expenses(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date TEXT,
        title TEXT,
        amount INTEGER,
        note TEXT
      )
    ''');
    
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT UNIQUE,
        password TEXT,
        role TEXT
      )
    ''');
       
    await db.execute('''
     CREATE TABLE session (
        id INTEGER PRIMARY KEY,
        user_id INTEGER
      )
    ''');
  }
}