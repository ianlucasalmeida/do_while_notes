import 'package:isar/isar.dart';

part 'note.g.dart'; // O gerador vai criar este arquivo

@collection
class Note {
  Id id = Isar.autoIncrement; // ID automático

  late String title;
  late String content;
  late DateTime createdAt;

  String? mood; // Emoji do humor
  List<String>? tags;

  // Armazenamos a cor como inteiro (ex: 0xFFFFDB58)
  int colorValue = 0xFFFFFFFF; 
}