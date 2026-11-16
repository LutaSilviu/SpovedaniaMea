import 'package:flutter/material.dart';
import 'package:health_example/backgrounds/dirt_background.dart';
import 'package:health_example/components/add_sin_dialog.dart';
import 'package:health_example/components/app_card.dart';
import 'package:health_example/components/custom_calendar.dart';
import 'package:health_example/models/sin.dart';
import 'package:health_example/providers/sin_calendar_provider.dart';
import 'package:health_example/theme/app_colors.dart';
import 'package:provider/provider.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  void showAddPacatDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        context.read<SinCalendarProvider>().loadSins();
        return AddPacatBottomSheet();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: context
              .watch<SinCalendarProvider>()
              .selectedDate
              .isAfter(DateTime.now())
          ? null
          : FloatingActionButton(
              onPressed: () => showAddPacatDialog(context),
              child: const Icon(Icons.add),
              backgroundColor:
                  Theme.of(context).floatingActionButtonTheme.backgroundColor,
              shape: Theme.of(context).floatingActionButtonTheme.shape,
            ),
      body: Stack(
        children: [
          BackgroundDirt(),
          Positioned.fill(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomCalendar(
                  onDaySelected: (selectedDay) async {
                    final provider = context.read<SinCalendarProvider>();
                    provider.setSelectedDate(selectedDay);
                    await provider.getDailySinsForDate();
                  },
                ),
                Divider(thickness: 0.5),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 16),
                        Text(
                          "Păcate pe ziua selectată",
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 16),
                        Expanded(
                          child: Consumer<SinCalendarProvider>(
                            builder: (context, provider, child) {
                              List<Sin> dailySinsForSelectedDate =
                                  provider.dailySinsForSelectedDate;
                              return ListView.builder(
                                itemCount: dailySinsForSelectedDate.length,
                                itemBuilder: (context, index) {
                                  return AppCard(
                                    // TODO: add slider with delete functionality
                                    color: AppColors.white,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        children: [
                                          Image.asset(
                                            'assets/illustrations/sin.png',
                                            width: 40,
                                            height: 40,
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Text(
                                              dailySinsForSelectedDate[index]
                                                  .name,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyLarge,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
