import 'package:hive/hive.dart';

part 'daily_sin.g.dart';

@HiveType(typeId: 1)
class DailySin extends HiveObject {
  DailySin({
    required this.sinId,
    required this.date,
    this.confessed = false,
  });

  @HiveField(0)
  String sinId;

  @HiveField(1)
  DateTime date;

  @HiveField(2)
  bool confessed;
}
