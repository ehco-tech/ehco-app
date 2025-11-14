class News {
  final String title;
  final String source;
  final String timeAgo;
  final List<String> tags;
  final String imageUrl;

  News({
    required this.title,
    required this.source,
    required this.timeAgo,
    required this.tags,
    required this.imageUrl,
  });
}
