import 'package:health_example/models/pacat_zi.dart';
import 'package:hive/hive.dart';

class PacatZiService {
  Future<void> insertPacatZi({
    required String pacatId,
    required DateTime data,
  }) async {
    final box = Hive.box<PacatZi>('pacate_zi_box');

    final pacatZi = PacatZi(
      pacatId: pacatId,
      data: DateTime(data.year, data.month, data.day), // normalizezi data
      spovedit: false,
    );

    await box.add(pacatZi);
  }

  Future<List<PacatZi>> getAllPacateZi() async {
    final box = Hive.box<PacatZi>('pacate_zi_box');
    return box.values.toList();
  }

  Future<bool> insertPacatZiIfNotExists({
    required String pacatId,
    required DateTime data,
  }) async {
    final box = Hive.box<PacatZi>('pacate_zi_box');

    final exists = box.values.any((p) =>
        p.pacatId == pacatId &&
        p.data.year == data.year &&
        p.data.month == data.month &&
        p.data.day == data.day);

    if (exists) return false;

    await insertPacatZi(pacatId: pacatId, data: data);
    return true;
  }
}
