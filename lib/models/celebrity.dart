import 'news.dart';

class Celebrity {
  final String name;
  final List<News> news;
  final String? imageUrl;

  Celebrity({required this.name, required this.news, this.imageUrl});
}
