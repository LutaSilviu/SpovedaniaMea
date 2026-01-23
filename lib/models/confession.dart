import 'package:hive/hive.dart';

part 'confession.g.dart';

@HiveType(typeId: 2)
class Confession extends HiveObject {
  @HiveField(0)
  DateTime dateOfConfession;

  @HiveField(1)
  List<String> sinsConfessed; // sinId

  Confession({
    required this.dateOfConfession,
    required this.sinsConfessed,
  });
}
