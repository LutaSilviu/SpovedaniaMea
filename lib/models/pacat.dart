import 'package:hive/hive.dart';

part 'pacat.g.dart';

@HiveType(typeId: 0)
class Pacat extends HiveObject {
  Pacat({
    required this.id,
    required this.nume,
    required this.categorie,
    this.custom = false,
  });

  @HiveField(0)
  String id;

  @HiveField(1)
  String nume;

  @HiveField(2)
  int categorie;

  @HiveField(3)
  bool custom; // true = adaugat de utilizator

  factory Pacat.fromJson(Map<String, dynamic> json) {
    return Pacat(
      id: json['id'],
      nume: json['nume'],
      categorie: json['categorie'],
      custom: json['custom'] ?? false,
    );
  }
}
