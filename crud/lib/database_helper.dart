import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'user.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;
  DatabaseHelper._internal();
  Future<Database> get db async {
    _database ??= await initDb();
    return _database!;
  }

  Future<Database> initDb() async {
    String databasePath = await getDatabasesPath();
    String path = join(databasePath, 'appDB.db');
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE Tbusers (
        id TEXT PRIMARY KEY,
        username TEXT NOT NULL,
        email TEXT NOT NULL,
        password TEXT NOT NULL,
        createdAt TEXT NOT NULL

        
      )
    ''');
  }

  Future<int> insertUser(User user) async {
    Database db = await instance.db;
    return await db.insert('Tbusers', user.toMap());
  }

  Future<List<Map<String, dynamic>>> getAllUsers() async {
    Database db = await instance.db;
    return await db.query('Tbusers');
  }

  Future<int> updateUser(User user) async {
    Database db = await instance.db;
    return await db.update(
      'Tbusers',
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  Future<int> deleteUser(String id) async {
    Database db = await instance.db;
    return await db.delete('Tbusers', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> deleteAllUsers() async {
    Database db = await instance.db;
    await db.delete('Tbusers');
  }

  Future<void> initializeUsers() async {
    List<User> usersToadd = [
      User(
        username: 'alice',
        email: 'alice@example.com',
        id: '1',
        password: '125888',
        createdAt: DateTime.now().toString(),
      ),
      User(
        username: 'bob',
        email: 'bob@exampl.com',
        id: '2',
        password: '125888',
        createdAt: DateTime.now().toString(),
      ),
    ];
    for (User user in usersToadd) {
      await insertUser(user);
    }
  }
}
