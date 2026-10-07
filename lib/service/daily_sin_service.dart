import 'package:health_example/models/daily_sin.dart';
import 'package:health_example/models/sin.dart';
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

  Future<List<DailySin>> getDailySinByDate(DateTime date) async {
    final box = Hive.box<DailySin>('daily_sins_box');

    try {
      final dailySin = box.values
          .where((p) =>
              p.date.year == date.year &&
              p.date.month == date.month &&
              p.date.day == date.day)
          .toList();
      return dailySin;
    } catch (e) {
      throw Exception('DailySin for date $date not found');
    }
  }

  Future<List<int>> getDailySinCountsForPastDays(
      int numberOfDays, Sin sin) async {
    final box = Hive.box<DailySin>('daily_sins_box');
    final now = DateTime.now();
    List<int> counts = [];

    for (int i = 0; i < numberOfDays; i++) {
      final date =
          DateTime(now.year, now.month, now.day).subtract(Duration(days: i));
      final count = box.values
          .where((p) =>
              p.date.year == date.year &&
              p.date.month == date.month &&
              p.date.day == date.day &&
              p.sinId == sin.id)
          .length;
      counts.add(count);
    }

    return counts;
  }

  Future<void> clearAllDailySins() async {
    final box = Hive.box<DailySin>('daily_sins_box');
    await box.clear();
  }
}
