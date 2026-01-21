import 'package:flutter/material.dart';
import 'package:health_example/components/primary_button.dart';
import 'package:health_example/consts/enums.dart';
import 'package:health_example/theme/app_colors.dart';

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
                child: ListView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.all(16),
                  itemCount: SinCategory.values.length,
                  itemBuilder: (context, index) => _CategorySection(
                    title: SinCategory.values[index].label,
                    icon: SinCategory.values[index].icon,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: PrimaryButton(
                  text: 'Adaugă păcatele selectate',
                  onPressed: () => Navigator.pop(context),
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

  const _CategorySection({
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title),
      children: List.generate(
        3,
        (index) => CheckboxListTile(
          value: false, // TODO: state
          onChanged: (_) {},
          title: Text('Păcat exemplu ${index + 1}'),
        ),
      ),
    );
  }
}
