import 'package:hive/hive.dart';

part 'pacat_zi.g.dart';

@HiveType(typeId: 1)
class PacatZi extends HiveObject {
  PacatZi({
    required this.pacatId,
    required this.data,
    this.spovedit = false,
  });

  @HiveField(0)
  String pacatId;

  @HiveField(1)
  DateTime data;

  @HiveField(2)
  bool spovedit;
}
