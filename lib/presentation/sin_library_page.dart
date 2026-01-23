import 'package:flutter/material.dart';
import 'package:health_example/backgrounds/dirt_background.dart';
import 'package:health_example/components/app_card.dart';
import 'package:health_example/consts/app_consts.dart';
import 'package:health_example/consts/enums.dart';
import 'package:health_example/models/sin.dart';
import 'package:health_example/presentation/add_sin_page.dart';
import 'package:health_example/providers/sin_library_provider.dart';
import 'package:health_example/theme/app_colors.dart';
import 'package:provider/provider.dart';

class SinLibraryPage extends StatelessWidget {
  const SinLibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(AppConsts.sinLibraryTitle),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        shape: Theme.of(context).floatingActionButtonTheme.shape,
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add),
        onPressed: () {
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
                  onSubmitted: (value) {
                    context.read<SinLibraryProvider>().updateSearchQuery(value);
                  },
                ),
              ),

              Expanded(
                child: Consumer<SinLibraryProvider>(
                  builder: (context, provider, child) {
                    List<Sin> sins = provider.filteredSins;
                    List<SinCategory> categories = provider.sinCategories;
                    return ListView.builder(
                      itemCount: categories.length,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemBuilder: (context, index) => _SinCategory(
                        title: categories[index].label,
                        sins: sins
                            .where((sin) =>
                                sin.category == categories[index].index)
                            .toList(),
                      ),
                    );
                  },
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
  final List<Sin> sins;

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
        children: sins.map((sin) {
          return _SinItem(
            sin: sin.name,
            onEdit: (String newName) {
              sin.name = newName;
              context.read<SinLibraryProvider>().editSin(sin);
            },
            onDelete: () {
              context.read<SinLibraryProvider>().deleteSin(sin);
            },
          );
        }).toList(),
      ),
    );
  }
}

class _SinItem extends StatelessWidget {
  final String sin;
  final Function(String) onEdit;
  final Function() onDelete;

  const _SinItem({
    required this.sin,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      tilePadding: const EdgeInsets.symmetric(horizontal: 16),
      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      title: Text(sin),
      trailing: const Icon(Icons.more_vert, size: 18),
      children: [
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                icon: const Icon(Icons.edit, size: 18),
                label: const Text('Edit'),
                onPressed: () {
                  // TODO: edit sin
                  showDialog(
                    context: context,
                    builder: (context) => getEditDialog(
                      context,
                      onEdit,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                icon: const Icon(Icons.delete_outline, size: 18),
                label: const Text('Delete'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.redAccent,
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => getAlert(context, onDelete),
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}

AlertDialog getAlert(BuildContext context, Function() onDelete) => AlertDialog(
      title: const Text('Confirm Deletion'),
      content: const Text('Are you sure you want to delete this sin?'),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            onDelete();
            Navigator.of(context).pop();
          },
          child: const Text('Delete'),
        ),
      ],
    );

Dialog getEditDialog(BuildContext context, Function(String) onSave) {
  final TextEditingController _controller = TextEditingController();
  return Dialog(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    child: SizedBox(
      height: 200,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Edit Sin',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'New Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                if (_controller.text.isNotEmpty) onSave(_controller.text);
                Navigator.of(context).pop();
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    ),
  );
}
