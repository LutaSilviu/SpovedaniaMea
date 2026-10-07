import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:health_example/components/add_sin_dialog.dart';
import 'package:health_example/components/app_card.dart';
import 'package:health_example/components/primary_button.dart';
import 'package:health_example/providers/sin_calendar_provider.dart';
import 'package:health_example/theme/app_colors.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void showAddPacatDialog(BuildContext context, {DateTime? selectedDate}) {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) {
          context.read<SinCalendarProvider>().loadSins();
          return AddPacatBottomSheet(selectedDate: selectedDate);
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            SizedBox(height: 20),
            Text(
              'Bine ai venit!',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            SizedBox(height: 20),
            AppCard(
              color: AppColors.white,
              child: Column(
                children: [
                  SizedBox(height: 20),
                  Icon(FontAwesomeIcons.cross, color: AppColors.accent),
                  Text(
                    'Numar de zile',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text('Poti adauga continut aici.'),
                  SizedBox(height: 20),
                ],
              ),
            ),
            SizedBox(height: 20),
            PrimaryButton(
              icon: FontAwesomeIcons.cross,
              text: "Adauga pacat",
              onPressed: () {
                showAddPacatDialog(context, selectedDate: DateTime.now());
              },
            ),
            SizedBox(height: 20),
            AppCard(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/illustrations/chapel.png',
                    height: 100,
                    width: 100,
                    fit: BoxFit.contain,
                  ),
                  Text(
                    'Pregateste-te \npentru spovedanie',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(),
            ),
            Image(
              image: AssetImage('assets/illustrations/church2.png'),
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}
