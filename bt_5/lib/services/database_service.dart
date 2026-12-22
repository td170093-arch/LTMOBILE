
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:uuid/uuid.dart';

import '../models/user_model.dart';

class DatabaseService {
  static final DatabaseService instance =
  DatabaseService._internal();

  factory DatabaseService() => instance;

  DatabaseService._internal();

  Database? _database;

  final Uuid uuid = const Uuid();

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await initDatabase();
    return _database!;
  }

  Future<Database> initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'users.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE Users (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            email TEXT NOT NULL,
            age INTEGER NOT NULL
          )
        ''');
      },
    );
  }

  // Thêm người dùng
  Future<int> insertUser(UserModel user) async {
    final db = await database;

    return await db.insert(
      'Users',
      user.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Lấy danh sách người dùng
  Future<List<UserModel>> getUsers() async {
    final db = await database;

    final result = await db.query(
      'Users',
      orderBy: 'name ASC',
    );

    return result.map((e) => UserModel.fromJson(e)).toList();
  }

  // Cập nhật người dùng
  Future<int> editUser(UserModel user) async {
    final db = await database;

    return await db.update(
      'Users',
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  // Xóa người dùng
  Future<int> deleteUser(String id) async {
    final db = await database;

    return await db.delete(
      'Users',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
