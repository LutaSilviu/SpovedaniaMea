import 'package:flutter/material.dart';
import 'package:health_example/theme/app_colors.dart';

class CategoryTile extends StatelessWidget {
  final String title;
  final IconData icon;

  const CategoryTile(this.title, this.icon);

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      children: [],
    );
  }
}
