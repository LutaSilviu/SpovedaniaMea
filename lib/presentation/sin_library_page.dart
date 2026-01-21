import 'package:flutter/material.dart';
import 'package:health_example/backgrounds/dirt_background.dart';
import 'package:health_example/components/app_card.dart';
import 'package:health_example/consts/enums.dart';
import 'package:health_example/presentation/add_sin_page.dart';
import 'package:health_example/theme/app_colors.dart';

class SinLibraryPage extends StatelessWidget {
  const SinLibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Librărie păcate'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        shape: Theme.of(context).floatingActionButtonTheme.shape,
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add),
        onPressed: () {
          // TODO: Navigator.push -> CreateSinPage
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddSinPage(),
            ),
          );
        },
      ),
      body: Stack(
        children: [
          BackgroundDirt(),
          Column(
            children: [
              // 🔍 Search
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Caută păcat',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              Expanded(
                child: ListView.builder(
                  itemCount: SinCategory.values.length,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemBuilder: (context, index) => _SinCategory(
                    title: SinCategory.values[index].label,
                    sins: [
                      'Mânie',
                      'Necredință',
                      'Deznădejde',
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SinCategory extends StatelessWidget {
  final String title;
  final List<String> sins;

  const _SinCategory({
    required this.title,
    required this.sins,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: ExpansionTile(
        title: Text(
          title,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        children: sins
            .map(
              (sin) => ListTile(
                title: Text(sin),
                trailing: const Icon(
                  Icons.chevron_right,
                  size: 18,
                ),
                onTap: () {
                  // TODO: edit sin (optional)
                },
              ),
            )
            .toList(),
      ),
    );
  }
}
