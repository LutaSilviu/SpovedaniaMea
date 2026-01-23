import 'package:flutter/material.dart';
import 'package:health_example/components/primary_button.dart';
import 'package:health_example/consts/enums.dart';
import 'package:health_example/providers/sin_library_provider.dart';
import 'package:provider/provider.dart';

class AddSinPage extends StatefulWidget {
  const AddSinPage({super.key});

  @override
  State<AddSinPage> createState() => _AddSinPageState();
}

class _AddSinPageState extends State<AddSinPage> {
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();

  SinCategory _selectedCategory = SinCategory.values.first;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Creează păcat'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Nume păcat',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  hintText: 'Ex: Minciună',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Categorie',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<SinCategory>(
                    value: _selectedCategory,
                    isExpanded: true,
                    items: SinCategory.values
                        .map(
                          (c) => DropdownMenuItem(
                            value: c,
                            child: Text(c.label),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _selectedCategory = value);
                      }
                    },
                  ),
                ),
              ),
              Expanded(child: SizedBox()),
              PrimaryButton(
                text: 'Salvează păcat',
                onPressed: _onSave,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onSave() {
    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Introdu numele păcatului'),
        ),
      );
      return;
    }

    context.read<SinLibraryProvider>().addSin(
          _nameController.text.trim(),
          _selectedCategory,
        );

    Navigator.pop(context);
  }
}
