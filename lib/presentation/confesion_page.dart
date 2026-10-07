import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:health_example/components/primary_button.dart';
import 'package:health_example/models/sin.dart';
import 'package:health_example/providers/confession_provider.dart';
import 'package:health_example/theme/app_colors.dart';
import 'package:k_chart_plus/k_chart_plus.dart';
import 'package:provider/provider.dart';

class ConfessionPage extends StatelessWidget {
  const ConfessionPage({super.key});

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
              child: Consumer<ConfessionProvider>(
                builder: (context, provider, child) {
                  List<Sin> sinsToConfess = provider.sinsToConfess;
                  if (sinsToConfess.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Nu ai păcate de mărturisit. Felicitări!',
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge!
                                .copyWith(color: AppColors.textSecondary),
                          ),
                          IconButton(
                            onPressed: () async {
                              await context
                                  .read<ConfessionProvider>()
                                  .fetchSinsToConfess();
                            },
                            iconSize: 40,
                            icon: Icon(Icons.refresh),
                          ),
                        ],
                      ),
                    );
                  }
                  return RefreshIndicator(
                    onRefresh: () async {
                      await context
                          .read<ConfessionProvider>()
                          .fetchSinsToConfess();
                    },
                    child: ListView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount: sinsToConfess.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(
                            '${sinsToConfess[index].name}',
                            style: Theme.of(context).textTheme.bodyLarge!,
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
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
              onPressed: () async {
                await context.read<ConfessionProvider>().confessSins();
              },
              icon: FontAwesomeIcons.church,
            ),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
