import 'package:hive/hive.dart';

part 'spovedanie.g.dart';

@HiveType(typeId: 2)
class Spovedanie extends HiveObject {
  @HiveField(0)
  DateTime data;

  @HiveField(1)
  List<String> pacateSpovedite; // pacatId

  Spovedanie({
    required this.data,
    required this.pacateSpovedite,
  });
}
