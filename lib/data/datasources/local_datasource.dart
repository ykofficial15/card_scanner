import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import '../models/card_model.dart';

class LocalDataSource {
  Database? _db;

  Future<void> init() async {
    final docs = await getApplicationDocumentsDirectory();
    final path = p.join(docs.path, 'cards.db');
    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, v) async {
        await db.execute(
          '''CREATE TABLE cards(id INTEGER PRIMARY KEY, name TEXT, email TEXT, phone TEXT, raw TEXT, imagePath TEXT)''',
        );
      },
    );
  }

  Future<void> saveCard(CardModel card) async {
    await _db!.insert('cards', card.toMap());
  }

  Future<List<CardModel>> getCards() async {
    final res = await _db!.query('cards', orderBy: 'id DESC');
    return res.map((e) => CardModel.fromMap(e)).toList();
  }
}
