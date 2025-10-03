import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/content_item.dart';
import '../providers/progress_provider.dart';
import 'article_screen.dart'; // Import your ArticleScreen

final List<ContentItem> mockContentList = [
  ContentItem(
    id: '1',
    title: 'Basic Reading 1',
    category: 'Basic',
    preview: 'Short preview paragraph about nature...',
    fullText: 'Full reading text about nature continues...',
    url: 'https://example.com/nature',
  ),
  ContentItem(
    id: '2',
    title: 'Story Example',
    category: 'Story',
    preview: 'Once upon a time in a faraway land...',
    fullText: 'Full story text starts here...',
    url: 'https://example.com/story',
  ),
];

class ContentLibraryScreen extends StatelessWidget {
  final String filter;

  ContentLibraryScreen({Key? key, this.filter = 'All'}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = context.watch<ProgressProvider>();
    final list = filter == 'All'
        ? mockContentList
        : mockContentList.where((e) => e.category == filter).toList();

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        title: Text(
          'Content Library',
          style: TextStyle(
              fontFamily: 'OpenDyslexic',
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary),
        ),
        backgroundColor: theme.colorScheme.background,
        iconTheme: IconThemeData(color: theme.colorScheme.primary),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: list.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: MediaQuery.of(context).size.width > 800 ? 3 : 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.3),
          itemBuilder: (context, idx) {
            final item = list[idx];
            final progress = provider.getProgress(item.id);
            return InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ArticleScreen(url: item.url),
                ),
              ),
              child: Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                elevation: 4,
                color: theme.cardColor,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.title,
                          style: TextStyle(
                              fontFamily: 'OpenDyslexic',
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: theme.colorScheme.primary)),
                      SizedBox(height: 8),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Text(item.preview,
                              style: TextStyle(
                                  fontFamily: 'OpenDyslexic',
                                  fontSize: 14,
                                  color: theme.colorScheme.onSurface)),
                        ),
                      ),
                      SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: progress,
                        minHeight: 6,
                        color: theme.colorScheme.secondary,
                        backgroundColor: theme.dividerColor,
                      ),
                      SizedBox(height: 4),
                      Text('${(progress * 100).toStringAsFixed(0)}% completed',
                          style: TextStyle(
                              fontFamily: 'OpenDyslexic',
                              fontSize: 12,
                              color: theme.colorScheme.primary)),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
