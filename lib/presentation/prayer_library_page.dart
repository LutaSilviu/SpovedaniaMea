import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:health_example/theme/app_colors.dart';

class PrayerLibraryPage extends StatefulWidget {
  const PrayerLibraryPage({super.key});

  @override
  State<PrayerLibraryPage> createState() => _PrayerLibraryPageState();
}

class _PrayerLibraryPageState extends State<PrayerLibraryPage> {
  late final Future<List<PrayerDocument>> _prayersFuture;
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    _prayersFuture = _loadPrayersFromAssets();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<List<PrayerDocument>> _loadPrayersFromAssets() async {
    final manifestContent = await rootBundle.loadString('AssetManifest.json');
    final Map<String, dynamic> manifestMap = jsonDecode(manifestContent);

    final prayerPaths = manifestMap.keys
        .where(
          (path) =>
              path.startsWith('assets/prayers/') &&
              !path.endsWith('/') &&
              (path.endsWith('.txt') || path.endsWith('.md')),
        )
        .toList()
      ..sort();

    final prayers = <PrayerDocument>[];

    for (final path in prayerPaths) {
      final raw = await rootBundle.loadString(path);
      final normalized = raw.replaceAll('\r\n', '\n').trim();

      if (normalized.isEmpty) {
        continue;
      }

      final lines = LineSplitter.split(normalized).toList();
      final title = lines.first.trim().isEmpty
          ? _titleFromPath(path)
          : lines.first.trim();
      final content = lines.length > 1
          ? lines.sublist(1).join('\n').trim()
          : 'Fara continut.';

      prayers.add(
        PrayerDocument(
          path: path,
          title: title,
          content: content,
        ),
      );
    }

    return prayers;
  }

  String _titleFromPath(String path) {
    final fileName = path.split('/').last;
    final withoutExt = fileName.replaceAll(RegExp(r'\.(txt|md)$'), '');
    return withoutExt.replaceAll('_', ' ');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Carte de rugaciuni'),
      ),
      body: FutureBuilder<List<PrayerDocument>>(
        future: _prayersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Text(
                  'Nu am putut incarca rugaciunile. Verifica fisierele din assets/prayers.',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final prayers = snapshot.data ?? [];
          if (prayers.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Text(
                  'Nu exista documente in assets/prayers.\n\nFormat: prima linie titlul, liniile urmatoare continutul.',
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(color: AppColors.textSecondary),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final safeIndex = _currentIndex.clamp(0, prayers.length - 1);
          final currentPrayer = prayers[safeIndex];

          return Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 110),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                      child: Row(
                        children: [
                          const Icon(Icons.auto_stories_outlined,
                              color: AppColors.accent),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              currentPrayer.title,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                          ),
                          Text(
                            '${safeIndex + 1}/${prayers.length}',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Divider(
                        color: Theme.of(context).dividerColor,
                        height: 1,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: prayers.length,
                        onPageChanged: (index) {
                          setState(() {
                            _currentIndex = index;
                          });
                        },
                        itemBuilder: (context, index) {
                          return _PrayerPageContent(
                            text: prayers[index].content,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: IgnorePointer(
                  child: Image.asset(
                    'assets/illustrations/church2.png',
                    height: 105,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _PrayerPageContent extends StatefulWidget {
  const _PrayerPageContent({required this.text});

  final String text;

  @override
  State<_PrayerPageContent> createState() => _PrayerPageContentState();
}

class _PrayerPageContentState extends State<_PrayerPageContent> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      controller: _scrollController,
      thumbVisibility: true,
      interactive: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Text(
            widget.text,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      ),
    );
  }
}

class PrayerDocument {
  PrayerDocument({
    required this.path,
    required this.title,
    required this.content,
  });

  final String path;
  final String title;
  final String content;
}
