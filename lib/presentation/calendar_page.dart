import 'package:flutter/material.dart';
import 'package:health_example/backgrounds/dirt_background.dart';
import 'package:health_example/components/add_sin_dialog.dart';
import 'package:health_example/components/app_card.dart';
import 'package:health_example/components/custom_calendar.dart';
import 'package:health_example/theme/app_colors.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  void showAddPacatDialog(BuildContext context, {DateTime? selectedDate}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddPacatBottomSheet(selectedDate: selectedDate),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () =>
            showAddPacatDialog(context, selectedDate: DateTime.now()),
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
                  onDaySelected: (selectedDay) {
                    // Handle day selection if needed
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
                          child: ListView.builder(
                            itemCount: 5, // TODO: dinamic
                            itemBuilder: (context, index) {
                              return AppCard(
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
                                      Text('Păcat ${index + 1}'),
                                      Expanded(child: Container()),
                                      Checkbox(
                                        value: false,
                                        onChanged: (newVal) {},
                                      )
                                    ],
                                  ),
                                ),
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
