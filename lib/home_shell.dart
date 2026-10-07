import 'package:flutter/material.dart';
import 'package:health_example/components/app_drawer.dart';
import 'package:health_example/consts/app_consts.dart';
import 'package:health_example/presentation/calendar_page.dart';
import 'package:health_example/presentation/confesion_page.dart';
import 'package:health_example/presentation/confession_history_calendar_page.dart';
import 'package:health_example/presentation/home_page.dart';
import 'package:health_example/presentation/statistics_page.dart';
import 'package:health_example/theme/app_colors.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    CalendarPage(),
    ConfessionPage(),
    StatisticsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: switch (_currentIndex) {
          0 => Text(AppConsts.appName),
          1 => Text(AppConsts.calendarName),
          2 => Text(AppConsts.confessionName),
          3 => Text(AppConsts.statisticsName),
          _ => Text(AppConsts.appName),
        },
        titleTextStyle: Theme.of(context).textTheme.headlineSmall,
        shape: Theme.of(context).appBarTheme.shape,
        actions: [
          if (_currentIndex == 2)
            IconButton(
              icon: const Icon(Icons.history_edu),
              onPressed: () async {
                await Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const ConfessionHistoryCalendarPage(),
                  ),
                );
              },
            ),
        ],
      ),
      drawer: const AppDrawer(),
      body: _pages[_currentIndex],
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (index) {
        setState(() => _currentIndex = index);
      },
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      elevation: 8,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.textSecondary,
      selectedLabelStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: const TextStyle(
        fontSize: 12,
      ),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Acasă',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.calendar_month_outlined),
          activeIcon: Icon(Icons.calendar_month),
          label: 'Calendar',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.church_outlined),
          activeIcon: Icon(Icons.church),
          label: 'Spovedanie',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.bar_chart_outlined),
          activeIcon: Icon(Icons.bar_chart),
          label: 'Statistici',
        ),
      ],
    );
  }
}
