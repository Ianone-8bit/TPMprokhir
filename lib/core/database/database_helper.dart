import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../features/habit/models/habit_model.dart';

class DatabaseHelper {
  // Singleton pattern agar database hanya diinisialisasi sekali
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('self_dev.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    // Mendapatkan path direktori default dari OS
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    // Buka database (akan trigger _createDB jika belum ada)
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  // Membuat struktur tabel saat aplikasi pertama kali diinstal
  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const intType = 'INTEGER NOT NULL';

    // 1. Tabel User (Sesuai kriteria login tanpa Firebase)
    await db.execute('''
      CREATE TABLE users (
        id $idType,
        username $textType UNIQUE,
        password_hash $textType
      )
    ''');

    // 2. Tabel Habit
    await db.execute('''
      CREATE TABLE habits (
        id $idType,
        title $textType,
        category $textType,
        timeOfDay $textType,
        isCompletedToday $intType
      )
    ''');

    // 3. Tabel History/Progress Habit
    await db.execute('''
      CREATE TABLE habit_progress (
        id $idType,
        habit_id $intType,
        date $textType,
        status $intType,
        FOREIGN KEY (habit_id) REFERENCES habits (id) ON DELETE CASCADE
      )
    ''');
  }

  // ====================================================
  // FUNGSI CRUD UNTUK HABIT
  // ====================================================

  // Create (Tambah habit baru)
  Future<int> insertHabit(HabitModel habit) async {
    final db = await instance.database;
    return await db.insert('habits', habit.toMap());
  }

  // Read (Ambil semua habit)
  Future<List<HabitModel>> getAllHabits() async {
    final db = await instance.database;
    final result = await db.query('habits');
    return result.map((json) => HabitModel.fromMap(json)).toList();
  }

  // Update (Ubah status selesai/belum)
  Future<int> updateHabit(HabitModel habit) async {
    final db = await instance.database;
    return db.update(
      'habits',
      habit.toMap(),
      where: 'id = ?',
      whereArgs: [habit.id],
    );
  }

  // Delete (Hapus habit)
  Future<int> deleteHabit(int id) async {
    final db = await instance.database;
    return await db.delete(
      'habits',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Tutup koneksi database
  Future close() async {
    final db = await instance.database;
    db.close();
  }
}