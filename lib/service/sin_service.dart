import 'dart:convert';
import 'dart:developer';

import 'package:flutter/services.dart';
import 'package:health_example/models/sin.dart';
import 'package:hive/hive.dart';

class SinService {
  final Box<Sin> sinsBox = Hive.box<Sin>('sin_box');

  Future<void> insertSin({
    required String nume,
    required int categorie,
    bool custom = true,
  }) async {
    final sin = Sin(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: nume,
      category: categorie,
      custom: custom,
    );

    await sinsBox.add(sin);
    log('Inserted sin: ${sin.name} with id: ${sin.id}');
  }

  Future<List<Sin>> getAllSins() async {
    print('Fetched ${sinsBox.length} sins from database.');
    return sinsBox.values.toList();
  }

  Future<void> seedSinsFromAssetsIfEmpty() async {
    if (sinsBox.isNotEmpty) return;
    final jsonString = await rootBundle.loadString('assets/seed/sins.json');

    final List<dynamic> decoded = jsonDecode(jsonString);

    final List<Sin> sins = [];

    for (final categorieEntry in decoded) {
      final int categorie = categorieEntry['category'];
      final List<dynamic> listaSins = categorieEntry['sins'];

      for (final numeSin in listaSins) {
        sins.add(
          Sin(
            id: _generateId(numeSin, categorie),
            name: numeSin,
            category: categorie,
            custom: false,
          ),
        );
      }
    }

    await sinsBox.addAll(sins);
  }

  String _generateId(String nume, int categorie) {
    return '${categorie}_$nume'
        .toLowerCase()
        .replaceAll(' ', '_')
        .replaceAll(RegExp(r'[^a-z0-9_]'), '');
  }

  Future<void> clearAllSins() async {
    await sinsBox.clear();
  }

  Future<void> updateSinName(Sin sin) async {
    await sin.save();
  }

  Future<void> deleteSin(Sin sin) async {
    log("Deleting sin with id: ${sin.id} and name: ${sin.name}");
    final key = sinsBox.keys.firstWhere((k) => sinsBox.get(k)!.id == sin.id);
    await sinsBox.delete(key);
  }

  Future<Sin> getSinById(String sinId) async {
    try {
      final sin = sinsBox.values.firstWhere((sin) => sin.id == sinId);
      return sin;
    } catch (e) {
      throw Exception('Sin with id $sinId not found');
    }
  }
}
