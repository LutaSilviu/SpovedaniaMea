import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:health_example/components/primary_button.dart';
import 'package:health_example/theme/app_colors.dart';

class ConffesionPage extends StatelessWidget {
  const ConffesionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16),
            Text(
              'Pregateste spovedania ta',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            SizedBox(height: 16),
            Expanded(
                child: ListView.builder(
              itemCount: 10,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Icon(Icons.check_box_outline_blank),
                  title: Text(
                    'Păcat ${index + 1}',
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge!
                        .copyWith(color: AppColors.textSecondary),
                  ),
                );
              },
            )),
            SizedBox(height: 20),
            Text(
              '”Toate acestea și mai multe am făcut, de care îmi pare rău și mă hotărăsc' +
                  ' cu ajutorul lui Dumnezeu și al Maicii Domnului, să nu le mai fac. ' +
                  'Rog pe duhovnicul meu să-mi dea canon după Pravila Bisericii. Amin.”',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: AppColors.textSecondary,
                    fontStyle: FontStyle.italic,
                  ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            PrimaryButton(
              text: "Am fost la spovedanie",
              onPressed: () {},
              icon: FontAwesomeIcons.church,
            ),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
