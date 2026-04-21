import 'package:flutter/material.dart';
import '../models/article.dart';
import '../services/rss_service.dart';
import '../widgets/news_card.dart';

class LatestScreen extends StatefulWidget {
  const LatestScreen({super.key});

  @override
  LatestScreenState createState() => LatestScreenState();
}

class LatestScreenState extends State<LatestScreen> {
  final RssService _rssService = RssService();
  late Future<List<Article>> _articlesFuture;

  @override
  void initState() {
    super.initState();
    refreshData();
  }

  void refreshData() {
    setState(() {
      _articlesFuture = _rssService.getArticles(
        'https://vnexpress.net/rss/tin-moi-nhat.rss',
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Article>>(
      future: _articlesFuture,
      builder: (context, snapshot) {
        if (!snapshot.hasData)
          return const Center(child: CircularProgressIndicator());

        // Chỉ lấy 10 tin đầu tiên theo yêu cầu
        final articles = snapshot.data!.take(10).toList();

        return ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: articles.length,
          separatorBuilder: (context, index) => const Divider(height: 24),
          itemBuilder: (context, index) => NewsCard(article: articles[index]),
        );
      },
    );
  }
}
