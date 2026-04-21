import 'package:flutter/material.dart';
import '../models/article.dart';
import '../services/rss_service.dart';
import 'detail_screen.dart'; // Chúng ta sẽ dựng file này sau

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  final RssService _rssService = RssService();
  late Future<List<Article>> _articlesFuture;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  // Hàm để load dữ liệu lần đầu
  void _loadData() {
    setState(() {
      _articlesFuture = _rssService.getArticles(
        'https://vnexpress.net/rss/tin-moi-nhat.rss',
      );
    });
  }

  // Hàm này sẽ được MainWrapper gọi khi nhấn nút Refresh
  void refreshData() {
    _loadData();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Article>>(
      future: _articlesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Đã có lỗi xảy ra: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('Không có tin tức nào.'));
        }

        final articles = snapshot.data!;

        return ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: articles.length,
          separatorBuilder: (context, index) => const Divider(height: 24),
          itemBuilder: (context, index) {
            final article = articles[index];
            return InkWell(
              onTap: () {
                // Điều hướng sang màn hình chi tiết
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(url: article.link),
                  ),
                );
              },
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Khối văn bản bên trái
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          article.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Text(
                              'VnExpress',
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 12,
                              ),
                            ),
                            const Text('  •  '),
                            Text(
                              article.pubDate,
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Khối hình ảnh bên phải
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      article.imageUrl,
                      width: 110,
                      height: 75,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: 110,
                        height: 75,
                        color: Colors.grey[300],
                        child: const Icon(Icons.image_not_supported),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
