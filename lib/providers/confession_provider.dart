import 'package:flutter/material.dart';
import 'package:health_example/models/sin.dart';
import 'package:health_example/service/confession_service.dart';

class ConfessionProvider extends ChangeNotifier {
  ConfessionService _confessionService;

  ConfessionProvider(this._confessionService);

  List<Sin> _sinsToConfess = [];
  List<Sin> get sinsToConfess => _sinsToConfess;

  Future<void> fetchSinsToConfess() async {
    _sinsToConfess = await _confessionService.getAllSinsForConfesion();
    notifyListeners();
  }

  Future<void> confessSins() async {
    await _confessionService.insertConfession(
        sinsIds: _sinsToConfess.map((sin) => sin.id).toList());
    await fetchSinsToConfess();
    notifyListeners();
  }
}
