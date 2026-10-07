import 'package:flutter/material.dart';
import 'package:health_example/backgrounds/dirt_background.dart';
import 'package:health_example/components/app_card.dart';
import 'package:health_example/components/sin_frequency_chart.dart';
import 'package:health_example/consts/enums.dart';
import 'package:health_example/providers/statistics_provider.dart';
import 'package:provider/provider.dart';

class StatisticsPage extends StatefulWidget {
  const StatisticsPage({super.key});

  @override
  State<StatisticsPage> createState() => _StatisticsPageState();
}

class _StatisticsPageState extends State<StatisticsPage> {
  SinCategory selectedCategory = SinCategory.values.first;
  StatsInterval selectedInterval = StatsInterval.days7;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        children: [
          BackgroundDirt(),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Consumer<StatisticsProvider>(
              builder: (context, provider, child) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _Selector(
                          listOfItems: provider.sinCatalog
                              .map(
                                (sin) => DropdownMenuItem(
                                  value: sin,
                                  child: Text(
                                    sin.name,
                                    overflow: TextOverflow.ellipsis,
                                    softWrap: true,
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (p1) async {
                            await provider.setSelectedSin(p1);
                          },
                          value: provider.selectedSin,
                        ),
                      ),
                      Expanded(
                        child: _Selector(
                          listOfItems: StatsInterval.values
                              .map(
                                (tf) => DropdownMenuItem(
                                  value: tf,
                                  child: Text(
                                    tf.label,
                                    overflow: TextOverflow.ellipsis,
                                    softWrap: true,
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (p1) async {
                            await provider.setNumberOfDays(p1);
                          },
                          value: provider.number_of_days,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Frecvența păcatului selectat',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  SinFrequencyChart(
                    interval: provider.number_of_days,
                    sinFrequencies: provider.sinStatistics,
                  ),
                  _StatCard(
                    totalCases: provider.sinStatistics.fold(
                        0, (previousValue, element) => previousValue + element),
                    numberOfDays: provider.number_of_days.days,
                    daysAgo: provider.getLastOccurrenceDaysAgo(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Selector extends StatelessWidget {
  const _Selector({
    required this.listOfItems,
    required this.onChanged,
    required this.value,
  });

  final List<DropdownMenuItem<dynamic>> listOfItems;
  final Function(dynamic) onChanged;
  final dynamic value;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: DropdownButton(
          isExpanded: true,
          icon: const SizedBox.shrink(),
          underline: SizedBox.shrink(),
          value: value,
          items: listOfItems,
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final int totalCases;
  final int numberOfDays;
  final int daysAgo;
  const _StatCard({
    required this.totalCases,
    required this.numberOfDays,
    required this.daysAgo,
  });
  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Total cazuri',
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        totalCases.toString(),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 48, // ⭐ IMPORTANT
                  child: VerticalDivider(
                    color: Theme.of(context).dividerColor,
                  ),
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Media zilnică',
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        (totalCases / numberOfDays).toStringAsFixed(2),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
                // SizedBox(
                //   height: 48,
                //   // ⭐ IMPORTANT
                //   child: VerticalDivider(
                //     color: Theme.of(context).dividerColor,
                //   ),
                // ),
              ],
            ),
            Divider(
              color: Theme.of(context).dividerColor,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Ultima dată',
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 6),
                Text(
                  DateTime.now()
                      .subtract(Duration(days: daysAgo))
                      .toLocal()
                      .toString()
                      .split(' ')[0],
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
