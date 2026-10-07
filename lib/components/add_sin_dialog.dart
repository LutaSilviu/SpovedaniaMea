import 'package:flutter/material.dart';
import 'package:health_example/components/primary_button.dart';
import 'package:health_example/consts/enums.dart';
import 'package:health_example/models/sin.dart';
import 'package:health_example/providers/sin_calendar_provider.dart';
import 'package:health_example/theme/app_colors.dart';
import 'package:provider/provider.dart';

class AddPacatBottomSheet extends StatelessWidget {
  const AddPacatBottomSheet({super.key, this.selectedDate});

  final DateTime? selectedDate;
  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.55,
      minChildSize: 0.35,
      maxChildSize: 0.9,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(24),
            ),
          ),
          child: Column(
            children: [
              _Handle(),
              _Header(),
              const Divider(height: 1),
              Expanded(
                child: Consumer<SinCalendarProvider>(
                  builder: (context, provider, child) => ListView.builder(
                    controller: scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount: SinCategory.values.length,
                    itemBuilder: (context, index) => _CategorySection(
                      title: SinCategory.values[index].label,
                      icon: SinCategory.values[index].icon,
                      sins: provider.selectedSins
                          .where(
                            (sin) =>
                                sin.keys.first.category ==
                                SinCategory.values[index].index,
                          )
                          .toList(),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: PrimaryButton(
                  text: 'Adaugă păcatele selectate',
                  onPressed: () {
                    context
                        .read<SinCalendarProvider>()
                        .addSelectedSinsForDate();

                    Navigator.of(context).pop();
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Handle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      width: 40,
      height: 4,
      decoration: BoxDecoration(
        color: Colors.grey.shade400,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Text(
        'Adaugă păcat',
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }
}

class _CategorySection extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Map<Sin, bool>> sins;

  const _CategorySection({
    required this.title,
    required this.icon,
    required this.sins,
  });

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title),
      children: sins
          .map(
            (sin) => ListTile(
              title: Text(sin.keys.first.name),
              trailing: Checkbox(
                value: sin.values.first,
                onChanged: (value) {
                  context
                      .read<SinCalendarProvider>()
                      .toggleSinSelection(sin.keys.first);
                },
              ),
            ),
          )
          .toList(),
    );
  }
}
