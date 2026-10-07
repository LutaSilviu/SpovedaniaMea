import 'package:flutter/material.dart';
import 'package:health_example/models/confession.dart';
import 'package:health_example/models/sin.dart';
import 'package:health_example/models/daily_sin.dart';
import 'package:health_example/home_shell.dart';
import 'package:health_example/providers/confession_provider.dart';
import 'package:health_example/providers/sin_calendar_provider.dart';
import 'package:health_example/providers/sin_library_provider.dart';
import 'package:health_example/providers/statistics_provider.dart';
import 'package:health_example/service/confession_service.dart';
import 'package:health_example/service/daily_sin_service.dart';
import 'package:health_example/service/sin_service.dart';
import 'package:health_example/theme/theme_data.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  Hive.registerAdapter(SinAdapter());
  Hive.registerAdapter(DailySinAdapter());
  Hive.registerAdapter(ConfessionAdapter());

  final sinBox = await Hive.openBox<Sin>('sin_box');
  final dailySinBox = await Hive.openBox<DailySin>('daily_sins_box');
  final confessionBox = await Hive.openBox<Confession>('confessions_box');

  final sinsService = SinService();
  final confessionService = ConfessionService();

  // await sinBox.clear();
  // await dailySinBox.clear();
  // await confessionBox.clear();

  await sinsService.seedSinsFromAssetsIfEmpty();
  await confessionService.seedConfessionsIfEmpty();

  runApp(
    MultiProvider(
      providers: [
        Provider<SinService>(
          create: (_) => SinService(),
        ),
        Provider<DailySinService>(
          create: (_) => DailySinService(),
        ),
        ChangeNotifierProvider<SinLibraryProvider>(
          lazy: false,
          create: (context) =>
              SinLibraryProvider(context.read<SinService>())..fetchSins(),
        ),
        ChangeNotifierProvider<SinCalendarProvider>(
          lazy: false,
          create: (context) => SinCalendarProvider(
              context.read<SinService>(), context.read<DailySinService>())
            ..getDailySinsForDate(),
        ),
        Provider<ConfessionService>(
          create: (_) => confessionService,
        ),
        ChangeNotifierProvider<ConfessionProvider>(
          lazy: false,
          create: (context) =>
              ConfessionProvider(context.read<ConfessionService>())
                ..fetchSinsToConfess(),
        ),
        ChangeNotifierProvider<StatisticsProvider>(
          lazy: false,
          create: (context) => StatisticsProvider(
              context.read<SinService>(), context.read<DailySinService>())
            ..loadSinCatalog(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sprovedania Mea',
      theme: appTheme,
      home: const HomeShell(),
    );
  }
}
