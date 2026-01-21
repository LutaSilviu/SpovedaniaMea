import 'package:flutter/material.dart';
import 'package:health_example/models/pacat.dart';
import 'package:health_example/models/pacat_zi.dart';
import 'package:health_example/models/spovedanie.dart';
import 'package:health_example/home_shell.dart';
import 'package:health_example/providers/pacate_provider.dart';
import 'package:health_example/service/pacat_service.dart';
import 'package:health_example/theme/theme_data.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  Hive.registerAdapter(PacatAdapter());
  Hive.registerAdapter(PacatZiAdapter());
  Hive.registerAdapter(SpovedanieAdapter());

  await Hive.openBox<Pacat>('pacate_box');
  await Hive.openBox<PacatZi>('pacate_zi_box');
  await Hive.openBox<Spovedanie>('spovedanii_box');

  final pacateService = PacatService();
  await pacateService.clearAllPacate();
  await pacateService.seedPacateFromAssetsIfEmpty();

  runApp(
    MultiProvider(
      providers: [
        Provider<PacatService>(
          create: (_) => PacatService(),
        ),
        ChangeNotifierProvider<PacateProvider>(
          create: (context) =>
              PacateProvider(context.read<PacatService>())..fetchPacate(),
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
