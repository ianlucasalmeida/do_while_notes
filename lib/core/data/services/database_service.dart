import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/note.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  late Future<Isar> db;

  factory DatabaseService() {
    return _instance;
  }

  DatabaseService._internal() {
    db = _initDb();
  }

  Future<Isar> _initDb() async {
    if (Isar.instanceNames.isNotEmpty) {
      return Isar.getInstance()!;
    }
    final dir = await getApplicationDocumentsDirectory();
    return await Isar.open(
      [NoteSchema], // Registrando nosso modelo
      directory: dir.path,
    );
  }

  // --- MÉTODOS DE AÇÃO ---

  Future<void> saveNote(Note note) async {
    final isar = await db;
    await isar.writeTxn(() async {
      await isar.notes.put(note);
    });
  }

  Stream<List<Note>> listenToNotes() async* {
    final isar = await db;
    // Retorna notas ordenadas da mais recente para a mais antiga
    yield* isar.notes.where().sortByCreatedAtDesc().watch(fireImmediately: true);
  }

  Future<void> deleteNote(int id) async {
    final isar = await db;
    await isar.writeTxn(() async {
      await isar.notes.delete(id);
    });
  }
}