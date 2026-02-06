import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  AppDatabase._();

  static final AppDatabase instance = AppDatabase._();
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _init();
    return _db!;
  }

  Future<Database> _init() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'shopaura.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // Cart table
        await db.execute('''
          CREATE TABLE cart_items(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            productId INTEGER UNIQUE,
            title TEXT,
            price REAL,
            image TEXT,
            quantity INTEGER
          )
        ''');

        // Wishlist table
        await db.execute('''
          CREATE TABLE wishlist_items(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            productId INTEGER UNIQUE,
            title TEXT,
            price REAL,
            image TEXT
          )
        ''');
      },
    );
  }
}
