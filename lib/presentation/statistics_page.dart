import 'package:flutter/material.dart';
import 'package:health_example/backgrounds/dirt_background.dart';
import 'package:health_example/components/app_card.dart';
import 'package:health_example/components/sin_frequency_chart.dart';
import 'package:health_example/consts/enums.dart';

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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      //TODO: take all the sins in library
                      child: _Selector(
                        listOfItems: SinCategory.values
                            .map(
                              (c) => DropdownMenuItem(
                                value: c,
                                child: Text(
                                  c.label,
                                  overflow: TextOverflow.ellipsis,
                                  softWrap: true,
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (p1) {
                          selectedCategory = p1;
                          setState(() {});
                        },
                        value: selectedCategory,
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
                        onChanged: (p1) {
                          selectedInterval = p1;
                          setState(() {});
                        },
                        value: selectedInterval,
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
                SinFrequencyChart(interval: selectedInterval),
                _StatCard(),
              ],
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
  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        child: Row(
          children: [
            Expanded(
              flex: 2,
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
                    '18',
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
              flex: 1,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Media\nzilnică',
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '0.6',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 48,
              // ⭐ IMPORTANT
              child: VerticalDivider(
                color: Theme.of(context).dividerColor,
              ),
            ),
            Expanded(
              flex: 2,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Ultima dată',
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '12.01.2024',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
