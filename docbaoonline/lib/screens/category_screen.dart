import 'package:flutter/material.dart';
import '../models/article.dart';
import '../services/rss_service.dart';
import '../widgets/news_card.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  CategoryScreenState createState() => CategoryScreenState();
}

class CategoryScreenState extends State<CategoryScreen> {
  final RssService _rssService = RssService();
  String _selectedRss = 'https://vnexpress.net/rss/the-gioi.rss';

  final Map<String, String> _categories = {
    'Thế giới': 'https://vnexpress.net/rss/the-gioi.rss',
    'Thời sự': 'https://vnexpress.net/rss/thoi-su.rss',
    'Kinh doanh': 'https://vnexpress.net/rss/kinh-doanh.rss',
    'Giải trí': 'https://vnexpress.net/rss/giai-tri.rss',
    'Thể thao': 'https://vnexpress.net/rss/the-thao.rss',
  };

  void refreshData() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Thanh chọn chủ đề ngang
        SizedBox(
          height: 50,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: _categories.keys.map((name) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: ChoiceChip(
                  label: Text(name),
                  selected: _selectedRss == _categories[name],
                  onSelected: (bool selected) {
                    if (selected) {
                      setState(() => _selectedRss = _categories[name]!);
                    }
                  },
                ),
              );
            }).toList(),
          ),
        ),
        // Danh sách tin theo chủ đề
        Expanded(
          child: FutureBuilder<List<Article>>(
            future: _rssService.getArticles(_selectedRss),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }
              final articles = snapshot.data!;
              return ListView.separated(
                padding: const EdgeInsets.all(12),
                itemCount: articles.length,
                separatorBuilder: (context, index) => const Divider(height: 24),
                itemBuilder: (context, index) =>
                    NewsCard(article: articles[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}
