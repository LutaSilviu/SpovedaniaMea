import 'package:flutter/material.dart';
import 'package:health_example/models/confession.dart';
import 'package:health_example/models/sin.dart';
import 'package:health_example/components/app_card.dart';
import 'package:health_example/theme/app_colors.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:table_calendar/table_calendar.dart';

class ConfessionHistoryCalendarPage extends StatefulWidget {
  const ConfessionHistoryCalendarPage({super.key});

  @override
  State<ConfessionHistoryCalendarPage> createState() =>
      _ConfessionHistoryCalendarPageState();
}

class _ConfessionHistoryCalendarPageState
    extends State<ConfessionHistoryCalendarPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();
  bool _hasInitializedSelection = false;

  DateTime _dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();
    return '$day.$month.$year';
  }

  String _formatTime(DateTime date) {
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  String _sinNameById(String sinId) {
    final sinBox = Hive.box<Sin>('sin_box');
    final sin = sinBox.values.cast<Sin?>().firstWhere(
          (sin) => sin?.id == sinId,
          orElse: () => null,
        );
    return sin?.name ?? sinId;
  }

  void _showConfessionDetails(BuildContext context, Confession confession) {
    final sins =
        confession.sinsConfessed.map(_sinNameById).toList(growable: false);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: AppCard(
              color: AppColors.white,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Spovedanie din ${_formatDate(confession.dateOfConfession)}',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Ora: ${_formatTime(confession.dateOfConfession)}',
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Pacate marturisite',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    ...sins.map(
                      (sin) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.circle, size: 8),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                sin,
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.center,
                      child: Image.asset(
                        'assets/illustrations/church2.png',
                        height: 110,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final confessionBox = Hive.box<Confession>('confessions_box');

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Istoric spovedanii'),
      ),
      body: Stack(
        children: [
          ValueListenableBuilder<Box<Confession>>(
            valueListenable: confessionBox.listenable(),
            builder: (context, box, _) {
              final confessions = box.values.toList();
              final confessionsByDay = <DateTime, List<Confession>>{};

              for (final confession in confessions) {
                final key = _dateOnly(confession.dateOfConfession);
                confessionsByDay.putIfAbsent(key, () => []).add(confession);
              }

              if (confessionsByDay.isNotEmpty && !_hasInitializedSelection) {
                final latestDate = confessionsByDay.keys.toList()
                  ..sort((a, b) => a.compareTo(b));
                final initialDay = latestDate.last;
                _selectedDay = initialDay;
                _focusedDay = initialDay;
                _hasInitializedSelection = true;
              }

              final selectedConfessions =
                  confessionsByDay[_dateOnly(_selectedDay)] ?? [];

              if (confessionsByDay.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Text(
                      'Nu exista inca spovedanii salvate. Seed-ul nu a creat date sau box-ul este gol.',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                );
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 120),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: TableCalendar<Confession>(
                        firstDay: DateTime(2020, 1, 1),
                        lastDay: DateTime(2100, 12, 31),
                        focusedDay: _focusedDay,
                        headerStyle: const HeaderStyle(
                          formatButtonVisible: false,
                          titleCentered: true,
                        ),
                        calendarStyle: CalendarStyle(
                          isTodayHighlighted: true,
                          selectedDecoration: BoxDecoration(
                            color: AppColors.selected,
                            shape: BoxShape.circle,
                          ),
                          todayDecoration: BoxDecoration(
                            color: AppColors.today,
                            shape: BoxShape.circle,
                          ),
                          markerSize: 7,
                          markerDecoration: const BoxDecoration(
                            color: AppColors.accent,
                            shape: BoxShape.circle,
                          ),
                        ),
                        selectedDayPredicate: (day) =>
                            isSameDay(_selectedDay, day),
                        eventLoader: (day) =>
                            confessionsByDay[_dateOnly(day)] ?? const [],
                        onDaySelected: (selectedDay, focusedDay) {
                          setState(() {
                            _selectedDay = selectedDay;
                            _focusedDay = focusedDay;
                          });
                        },
                        onPageChanged: (focusedDay) {
                          _focusedDay = focusedDay;
                        },
                      ),
                    ),
                    const Divider(height: 1),
                    Expanded(
                      child: selectedConfessions.isEmpty
                          ? Center(
                              child: Text(
                                'Nu exista spovedanii pentru ${_formatDate(_selectedDay)}.',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                      color: AppColors.textSecondary,
                                    ),
                                textAlign: TextAlign.center,
                              ),
                            )
                          : ListView.separated(
                              padding: const EdgeInsets.all(16),
                              itemCount: selectedConfessions.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 10),
                              itemBuilder: (context, index) {
                                final confession = selectedConfessions[index];
                                final sinsCount =
                                    confession.sinsConfessed.length;
                                final confessionTime =
                                    _formatTime(confession.dateOfConfession);

                                return InkWell(
                                  borderRadius: BorderRadius.circular(14),
                                  onTap: () => _showConfessionDetails(
                                      context, confession),
                                  child: AppCard(
                                    color: AppColors.white,
                                    child: Padding(
                                      padding: const EdgeInsets.all(14.0),
                                      child: Row(
                                        children: [
                                          const Icon(Icons.church_outlined,
                                              color: AppColors.accent),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Spovedanie la $confessionTime',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .titleMedium,
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  '$sinsCount pacate marturisite',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium
                                                      ?.copyWith(
                                                        color: AppColors
                                                            .textSecondary,
                                                      ),
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  'Apasa pentru detalii',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodySmall
                                                      ?.copyWith(
                                                        color: AppColors.accent,
                                                      ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const Icon(Icons.chevron_right,
                                              color: AppColors.textSecondary),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              );
            },
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: IgnorePointer(
              child: Image.asset(
                'assets/illustrations/church2.png',
                height: 110,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
