import 'package:flutter/material.dart';
import 'package:health_example/models/confession.dart';
import 'package:health_example/models/sin.dart';
import 'package:health_example/models/daily_sin.dart';
import 'package:health_example/home_shell.dart';
import 'package:health_example/providers/sin_library_provider.dart';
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

  await Hive.openBox<Sin>('sin_box');
  await Hive.openBox<DailySin>('daily_sins_box');
  await Hive.openBox<Confession>('confessions_box');

  final sinsService = SinService();
  await sinsService.clearAllSins();
  await sinsService.seedSinsFromAssetsIfEmpty();

  runApp(
    MultiProvider(
      providers: [
        Provider<SinService>(
          create: (_) => SinService(),
        ),
        ChangeNotifierProvider<SinLibraryProvider>(
          create: (context) =>
              SinLibraryProvider(context.read<SinService>())..fetchSins(),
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
