import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

enum SinCategory {
  god,
  church,
  neighbor,
  self,
  family,
  speech,
  spiritual,
  thought,
}

extension SinCategoryX on SinCategory {
  String get label {
    switch (this) {
      case SinCategory.god:
        return 'Față de Dumnezeu';
      case SinCategory.church:
        return 'Față de Biserică';
      case SinCategory.neighbor:
        return 'Față de aproapele';
      case SinCategory.self:
        return 'Față de mine însumi';
      case SinCategory.family:
        return 'Viața de familie';
      case SinCategory.speech:
        return 'Limbă, gând și simțuri';
      case SinCategory.spiritual:
        return 'Viața duhovnicească';
      case SinCategory.thought:
        return 'Păcate de gând și voință';
    }
  }
}

extension SinCategoryIcon on SinCategory {
  IconData get icon {
    switch (this) {
      case SinCategory.god:
        return FontAwesomeIcons.cross;
      case SinCategory.church:
        return FontAwesomeIcons.church;
      case SinCategory.neighbor:
        return FontAwesomeIcons.peopleGroup;
      case SinCategory.self:
        return FontAwesomeIcons.person;
      case SinCategory.family:
        return FontAwesomeIcons.house;
      case SinCategory.speech:
        return Icons.visibility_outlined;
      case SinCategory.spiritual:
        return Icons.self_improvement;
      case SinCategory.thought:
        return Icons.psychology;
    }
  }
}

enum StatsInterval {
  days7,
  days30,
}

extension StatsIntervalX on StatsInterval {
  String get label {
    switch (this) {
      case StatsInterval.days7:
        return 'Ultimele 7 zile';
      case StatsInterval.days30:
        return 'Ultimele 30 de zile';
    }
  }

  int get days {
    switch (this) {
      case StatsInterval.days7:
        return 7;
      case StatsInterval.days30:
        return 30;
    }
  }
}
