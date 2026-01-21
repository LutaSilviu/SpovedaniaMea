import 'package:health_example/models/pacat_zi.dart';
import 'package:health_example/models/spovedanie.dart';
import 'package:hive/hive.dart';

class SpovedanieService {
  Future<void> insertSpovedanie({
    required List<String> pacateIds,
  }) async {
    final spovedaniiBox = Hive.box<Spovedanie>('spovedanii_box');
    final pacateZiBox = Hive.box<PacatZi>('pacate_zi_box');

    final spovedanie = Spovedanie(
      data: DateTime.now(),
      pacateSpovedite: pacateIds,
    );

    await spovedaniiBox.add(spovedanie);

    // marchezi păcatele ca spovedite
    for (final pacatZi in pacateZiBox.values) {
      if (pacateIds.contains(pacatZi.pacatId) && !pacatZi.spovedit) {
        pacatZi.spovedit = true;
        await pacatZi.save();
      }
    }
  }
}
