import 'package:hive/hive.dart';

part 'sin.g.dart';

@HiveType(typeId: 0)
class Sin extends HiveObject {
  Sin({
    required this.id,
    required this.name,
    required this.category,
    this.custom = false,
  });

  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  int category;

  @HiveField(3)
  bool custom; // true = adaugat de utilizator

  factory Sin.fromJson(Map<String, dynamic> json) {
    return Sin(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      custom: json['custom'] ?? false,
    );
  }
}
