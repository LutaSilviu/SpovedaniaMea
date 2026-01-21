import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:health_example/models/pacat.dart';
import 'package:hive/hive.dart';

class PacatService {
  final Box<Pacat> pacateBox = Hive.box<Pacat>('pacate_box');

  Future<void> insertPacat({
    required String nume,
    required int categorie,
    bool custom = true,
  }) async {
    final pacat = Pacat(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      nume: nume,
      categorie: categorie,
      custom: custom,
    );

    await pacateBox.add(pacat);
  }

  Future<List<Pacat>> getAllPacate() async {
    print('Fetched ${pacateBox.length} pacate from database.');
    return pacateBox.values.toList();
  }

  Future<void> seedPacateFromAssetsIfEmpty() async {
    if (pacateBox.isNotEmpty) return;

    final jsonString = await rootBundle.loadString('assets/seed/pacate.json');

    final List<dynamic> decoded = jsonDecode(jsonString);

    final List<Pacat> pacate = [];

    for (final categorieEntry in decoded) {
      final int categorie = categorieEntry['categorie'];
      final List<dynamic> listaPacate = categorieEntry['pacate'];

      for (final numePacat in listaPacate) {
        pacate.add(
          Pacat(
            id: _generateId(numePacat, categorie),
            nume: numePacat,
            categorie: categorie,
            custom: false,
          ),
        );
      }
    }

    await pacateBox.addAll(pacate);
  }

  String _generateId(String nume, int categorie) {
    return '${categorie}_$nume'
        .toLowerCase()
        .replaceAll(' ', '_')
        .replaceAll(RegExp(r'[^a-z0-9_]'), '');
  }

  Future<void> clearAllPacate() async {
    await pacateBox.clear();
  }
}
