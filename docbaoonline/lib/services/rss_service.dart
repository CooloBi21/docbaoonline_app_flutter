import 'package:http/http.dart' as http;
import 'package:webfeed_plus/webfeed_plus.dart';
import 'package:html/parser.dart' show parse;
import '../models/article.dart';

class RssService {
  // Hàm lấy ảnh từ chuỗi HTML trong description của VnExpress
  String _extractImageUrl(String htmlContent) {
    try {
      var document = parse(htmlContent);
      var imgTag = document.getElementsByTagName('img').firstOrNull;
      if (imgTag != null) {
        return imgTag.attributes['src'] ?? '';
      }
    } catch (e) {
      print("Lỗi bóc tách ảnh: $e");
    }
    return 'https://via.placeholder.com/150'; // Ảnh mặc định nếu không tìm thấy
  }

  // Hàm lấy text mô tả (loại bỏ các thẻ HTML như <a>, <img>)
  String _parseDescription(String htmlContent) {
    try {
      var document = parse(htmlContent);
      return document.body?.text.trim() ?? '';
    } catch (e) {
      return htmlContent;
    }
  }

  // Hàm chính để fetch dữ liệu từ một URL RSS
  Future<List<Article>> getArticles(String url) async {
    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        // Parse RSS XML
        var rssFeed = RssFeed.parse(response.body);

        // Chuyển đổi từ RssItem của thư viện sang model Article của mình
        return rssFeed.items?.map((item) {
              return Article(
                title: item.title ?? 'No Title',
                description: _parseDescription(item.description ?? ''),
                pubDate: item.pubDate?.toString() ?? '',
                link: item.link ?? '',
                imageUrl: _extractImageUrl(item.description ?? ''),
              );
            }).toList() ??
            [];
      } else {
        throw Exception('Lỗi khi tải dữ liệu từ VnExpress');
      }
    } catch (e) {
      print("Error fetching RSS: $e");
      return [];
    }
  }
}
