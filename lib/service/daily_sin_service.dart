import 'package:health_example/models/daily_sin.dart';
import 'package:hive/hive.dart';

class DailySinService {
  Future<void> insertDailySin({
    required String sinId,
    required DateTime date,
  }) async {
    final box = Hive.box<DailySin>('daily_sins_box');

    final dailySin = DailySin(
      sinId: sinId,
      date: DateTime(date.year, date.month, date.day), // normalizezi data
      confessed: false,
    );

    await box.add(dailySin);
  }

  Future<List<DailySin>> getAllDailySins() async {
    final box = Hive.box<DailySin>('daily_sins_box');
    return box.values.toList();
  }

  Future<bool> insertDailySinIfNotExists({
    required String sinId,
    required DateTime date,
  }) async {
    final box = Hive.box<DailySin>('daily_sins_box');

    final exists = box.values.any((p) =>
        p.sinId == sinId &&
        p.date.year == date.year &&
        p.date.month == date.month &&
        p.date.day == date.day);

    if (exists) return false;

    await insertDailySin(sinId: sinId, date: date);
    return true;
  }
}
