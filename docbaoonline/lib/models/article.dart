class Article {
  final String title;
  final String description;
  final String pubDate;
  final String link;
  final String imageUrl;

  Article({
    required this.title,
    required this.description,
    required this.pubDate,
    required this.link,
    required this.imageUrl,
  });

  // Tạo một bài báo trống hoặc lỗi để tránh crash ứng dụng
  factory Article.empty() {
    return Article(
      title: 'Không có tiêu đề',
      description: '',
      pubDate: '',
      link: '',
      imageUrl: 'https://via.placeholder.com/150',
    );
  }
}
