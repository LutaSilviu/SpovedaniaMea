import 'package:flutter/material.dart';
import 'package:health_example/models/pacat.dart';
import 'package:health_example/service/pacat_service.dart';

class PacateProvider extends ChangeNotifier {
  final PacatService _service;

  PacateProvider(this._service);

  List<Pacat> _pacate = [];
  List<Pacat> get pacate => _pacate;

  Future<void> fetchPacate() async {
    _pacate = await _service.getAllPacate();
    notifyListeners();
  }
}
