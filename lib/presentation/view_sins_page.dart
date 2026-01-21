import 'package:flutter/material.dart';
import 'package:health_example/providers/pacate_provider.dart';
import 'package:provider/provider.dart';

class ViewSinsWidget extends StatelessWidget {
  const ViewSinsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer(builder: (context, PacateProvider pacateProvider, _) {
      final pacate = pacateProvider.pacate;

      return ListView.builder(
        itemCount: pacate.length,
        itemBuilder: (context, index) {
          final pacat = pacate[index];
          return ListTile(
            title: Text('Pacat: ${pacat.nume}'),
            subtitle: Text('Categorie: ${pacat.categorie}'),
          );
        },
      );
    });
  }
}
