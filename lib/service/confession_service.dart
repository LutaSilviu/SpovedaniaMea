import 'package:health_example/models/confession.dart';
import 'package:health_example/models/daily_sin.dart';
import 'package:hive/hive.dart';

class ConfessionService {
  Future<void> insertConfession({
    required List<String> sinsIds,
  }) async {
    final confessionBox = Hive.box<Confession>('confessions_box');
    final dailySinBox = Hive.box<DailySin>('daily_sins_box');

    final confession = Confession(
      dateOfConfession: DateTime.now(),
      sinsConfessed: sinsIds,
    );

    await confessionBox.add(confession);

    // marchezi păcatele ca spovedite
    for (final dailySin in dailySinBox.values) {
      if (sinsIds.contains(dailySin.sinId) && !dailySin.confessed) {
        dailySin.confessed = true;
        await dailySin.save();
      }
    }
  }
}
