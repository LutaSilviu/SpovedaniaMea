import 'package:health_example/models/confession.dart';
import 'package:health_example/models/daily_sin.dart';
import 'package:health_example/models/sin.dart';
import 'package:hive/hive.dart';

class ConfessionService {
  Future<void> seedConfessionsIfEmpty() async {
    final confessionBox = Hive.box<Confession>('confessions_box');
    if (confessionBox.isNotEmpty) {
      return;
    }

    final sinBox = Hive.box<Sin>('sin_box');
    final sinIds = sinBox.values.map((sin) => sin.id).toList();
    if (sinIds.isEmpty) {
      return;
    }

    final now = DateTime.now();
    final sampleDates = <DateTime>[
      DateTime(now.year, now.month, now.day - 30, 18, 20),
      DateTime(now.year, now.month, now.day - 24, 19, 10),
      DateTime(now.year, now.month, now.day - 18, 17, 45),
      DateTime(now.year, now.month, now.day - 12, 18, 5),
      DateTime(now.year, now.month, now.day - 7, 19, 30),
      DateTime(now.year, now.month, now.day - 3, 17, 55),
      DateTime(now.year, now.month, now.day),
    ];

    final seededConfessions = <Confession>[];
    for (var i = 0; i < sampleDates.length; i++) {
      final sinsCount = 2 + (i % 3);
      final selectedIds = <String>[];

      for (var j = 0; j < sinsCount; j++) {
        selectedIds.add(sinIds[(i + j) % sinIds.length]);
      }

      seededConfessions.add(
        Confession(
          dateOfConfession: sampleDates[i],
          sinsConfessed: selectedIds,
        ),
      );
    }

    await confessionBox.addAll(seededConfessions);
  }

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

  Future<List<Sin>> getAllSinsForConfesion() async {
    final dailySinBox = Hive.box<DailySin>('daily_sins_box');
    final sinBox = Hive.box<Sin>('sin_box');

    final List<Sin> sinsToConfess = <Sin>[];
    for (final dailySin in dailySinBox.values) {
      if (sinsToConfess.every((sin) => sin.id != dailySin.sinId)) {
        if (!dailySin.confessed) {
          final sin = sinBox.values.firstWhere(
            (sin) => sin.id == dailySin.sinId,
            orElse: () => Sin(id: dailySin.sinId, name: 'Unknown', category: 0),
          );

          sinsToConfess.add(sin);
        }
      }
    }

    return sinsToConfess;
  }
}
