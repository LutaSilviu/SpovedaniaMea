import 'package:flutter/material.dart';
import 'package:health_example/models/sin.dart';
import 'package:health_example/service/daily_sin_service.dart';
import 'package:health_example/service/sin_service.dart';

class SinCalendarProvider extends ChangeNotifier {
  final SinService _sinService;
  final DailySinService _dailySinService;

  SinCalendarProvider(this._sinService, this._dailySinService);

  List<Map<Sin, bool>> _selectedSins = [];
  List<Map<Sin, bool>> get selectedSins => _selectedSins;

  List<Sin> _dailySinsForSelectedDate = [];
  List<Sin> get dailySinsForSelectedDate => _dailySinsForSelectedDate;

  DateTime _selectedDate = DateTime.now();
  DateTime get selectedDate => _selectedDate;

  void setSelectedDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  Future<void> loadSins() async {
    _selectedSins =
        (await _sinService.getAllSins()).map((sin) => {sin: false}).toList();
    notifyListeners();
  }

  void toggleSinSelection(Sin sin) {
    for (var sinMap in _selectedSins) {
      if (sinMap.containsKey(sin)) {
        sinMap[sin] = !(sinMap[sin] ?? false);
        break;
      }
    }
    notifyListeners();
  }

  Future<void> addSelectedSinsForDate() async {
    final selectedSins = _selectedSins
        .where((sinMap) => sinMap.values.first)
        .map((sinMap) => sinMap.keys.first)
        .toList();

    for (var sin in selectedSins) {
      await _dailySinService.insertDailySinIfNotExists(
        sinId: sin.id,
        date: _selectedDate,
      );
    }

    await getDailySinsForDate();
  }

  List<Sin> getSelectedSins() {
    return _selectedSins
        .where((sinMap) => sinMap.values.first)
        .map((sinMap) => sinMap.keys.first)
        .toList();
  }

  Future<void> getDailySinsForDate() async {
    _dailySinsForSelectedDate.clear();
    final allDailySins =
        await _dailySinService.getDailySinByDate(_selectedDate);
    for (var dailySin in allDailySins) {
      final sin = await _sinService.getSinById(dailySin.sinId);
      _dailySinsForSelectedDate.add(sin);
    }
    notifyListeners();
  }

  Future<Sin> getSinById(String sinId) async {
    return await _sinService.getSinById(sinId);
  }
}
