import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:health_example/consts/enums.dart';
import 'package:health_example/models/sin.dart';
import 'package:health_example/service/sin_service.dart';

class SinLibraryProvider extends ChangeNotifier {
  final SinService _service;

  SinLibraryProvider(this._service);

  List<Sin> _sins = [];
  List<Sin> get sins => _sins;

  String? _searchQuery;
  String? get searchQuery => _searchQuery;

  void updateSearchQuery(String? query) {
    _searchQuery = query;
    notifyListeners();
  }

  List<Sin> get filteredSins {
    if (_searchQuery == null || _searchQuery!.isEmpty) {
      return _sins;
    } else {
      final lowerQuery = _searchQuery!.toLowerCase();
      return _sins
          .where((sin) => sin.name.toLowerCase().contains(lowerQuery))
          .toList();
    }
  }

  List<SinCategory> get sinCategories {
    List<Sin> activeSins = filteredSins;

    return SinCategory.values.where((category) {
      return activeSins.any((sin) => sin.category == category.index);
    }).toList();
  }

  Future<void> fetchSins() async {
    _sins = await _service.getAllSins();
    notifyListeners();
    log('Fetched ${_sins.length} sins from provider.');
  }

  Future<void> editSin(Sin sin) async {
    await _service.updateSinName(sin);
    await fetchSins();
  }

  Future<void> deleteSin(Sin sin) async {
    await _service.deleteSin(sin);
    await fetchSins();
  }

  Future<void> addSin(String name, SinCategory category) async {
    try {
      await _service.insertSin(
        nume: name,
        categorie: category.index,
      );
      await fetchSins();
    } catch (e) {
      print('Error adding sin: $e');
    }
  }
}
