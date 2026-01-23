import 'package:flutter/material.dart';
import 'package:health_example/consts/app_consts.dart';
import 'package:health_example/presentation/sin_library_page.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 300,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Spovedania Mea',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Jurnal personal',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            ),

            const Divider(thickness: 0.5),

            _DrawerItem(
              icon: Icons.book_outlined,
              title: AppConsts.sinLibraryTitle,
              onTap: () {
                Navigator.pop(context);
                // TODO: navigate
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SinLibraryPage(),
                  ),
                );
              },
            ),

            _DrawerItem(
              icon: Icons.file_upload_outlined,
              title: 'Export date',
              onTap: () {
                Navigator.pop(context);
              },
            ),

            _DrawerItem(
              icon: Icons.settings_outlined,
              title: 'Setări',
              onTap: () {
                Navigator.pop(context);
              },
            ),

            const Spacer(),

            const Divider(thickness: 0.5),

            // 🔹 Footer
            _DrawerItem(
              icon: Icons.info_outline,
              title: 'Despre aplicație',
              onTap: () {
                Navigator.pop(context);
              },
            ),

            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        icon,
        color: Theme.of(context).iconTheme.color,
        size: 22,
      ),
      title: Text(
        title,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      onTap: onTap,
      horizontalTitleGap: 12,
    );
  }
}
