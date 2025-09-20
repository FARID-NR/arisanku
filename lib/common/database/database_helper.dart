import 'dart:async';
import 'package:arisanku/common/database/member.dart';
import 'package:arisanku/common/database/preselected.dart';
import 'package:arisanku/common/database/winner.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';
import 'dart:io';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() {
    return _instance;
  }

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentsDirectory.path, 'arisan_db.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
          "CREATE TABLE members (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL)",
        );
        await db.execute(
          "CREATE TABLE winners (id INTEGER PRIMARY KEY AUTOINCREMENT, member_id INTEGER NOT NULL, date TEXT, FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE)",
        );
        await db.execute(
          "CREATE TABLE preselected (id INTEGER PRIMARY KEY AUTOINCREMENT, member_id INTEGER NOT NULL, period INTEGER, is_confirmed INTEGER DEFAULT 0, FOREIGN KEY (member_id) REFERENCES members(id) ON DELETE CASCADE)",
        );
      },
    );
  }

  ///  --- METHODS UNTUK TABEL MEMBERS ---

  Future<int> insertMember(Member member) async {
    final db = await database;
    return await db.insert(
      "members",
      member.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Member>> getMembers() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('members');
    return List.generate(maps.length, (index) {
      return Member.fromMap(maps[index]);
    });
  }

  Future<void> deleteMember(int id) async {
    final db = await database;
    await db.delete(
      'members',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // --- METHODS UNTUK TABEL WINNERS ---

Future<int> insertWinner(Winner winner) async {
    final db = await database;
    return await db.insert(
      'winners',
      winner.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Winner>> getWinners() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('winners');
    return List.generate(maps.length, (i) {
      return Winner.fromMap(maps[i]);
    });
  }

  // --- METHODS UNTUK TABEL PRESELECTED ---
  Future<void> insertPreselected(Preselected preselected) async {
    final db = await database;
    await db.insert(
      'preselected',
      preselected.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Preselected>> getPreselected() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('preselected');
    return List.generate(maps.length, (i) {
      return Preselected.fromMap(maps[i]);
    });
  }

  Future<void> deleteAllPreselected() async {
    final db = await database;
    await db.delete('preselected');
  }

  Future<void> deletePreselected(int memberId) async {
    final db = await database;
    await db.delete(
      'preselected',
      where: 'member_id = ?',
      whereArgs: [memberId],
    );
  }

}