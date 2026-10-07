import 'package:flutter/material.dart';
import 'package:health_example/consts/enums.dart';
import 'package:health_example/models/sin.dart';
import 'package:health_example/service/daily_sin_service.dart';
import 'package:health_example/service/sin_service.dart';

class StatisticsProvider extends ChangeNotifier {
  SinService _sinService;
  DailySinService _dailySinService;

  StatisticsProvider(this._sinService, this._dailySinService);

  List<Sin> _sinCatalog = [];
  List<Sin> get sinCatalog => _sinCatalog;

  List<int> _sinStatistics = [];
  List<int> get sinStatistics => _sinStatistics;

  Sin? _selectedSin;
  Sin? get selectedSin => _selectedSin;

  StatsInterval _number_of_days = StatsInterval.days7;
  StatsInterval get number_of_days => _number_of_days;

  Future<void> setNumberOfDays(StatsInterval days) async {
    _number_of_days = days;
    await getSinStatistics();
    notifyListeners();
  }

  Future<void> setSelectedSin(Sin sin) async {
    _selectedSin = sin;
    await getSinStatistics();
    notifyListeners();
  }

  Future<void> loadSinCatalog() async {
    _sinCatalog = await _sinService.getAllSins();
    _selectedSin = _sinCatalog.isNotEmpty ? _sinCatalog[0] : null;
    getSinStatistics();
    notifyListeners();
  }

  Future<void> getSinStatistics() async {
    if (_selectedSin == null) {
      _sinStatistics = [];
      return;
    }

    switch (_number_of_days) {
      case StatsInterval.days7:
        _sinStatistics = await _dailySinService.getDailySinCountsForPastDays(
            7, _selectedSin!);
        break;
      case StatsInterval.days30:
        _sinStatistics = await _dailySinService.getDailySinCountsForPastDays(
            30, _selectedSin!);
        break;
    }
    _sinStatistics = _sinStatistics.reversed.toList();

    notifyListeners();
  }

  int getLastOccurrenceDaysAgo() {
    if (_sinStatistics.isEmpty) return -1;

    for (int i = _sinStatistics.length - 1; i >= 0; i--) {
      if (_sinStatistics[i] > 0) {
        return _sinStatistics.length - 1 - i;
      }
    }
    return -1;
  }
}
