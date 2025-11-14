
import 'package:ehco_app/models/comment.dart';

class ArticleData {
  final String title;
  final String source;
  final String date;
  final String content;
  final List<CommentData> comments;

  ArticleData({
    required this.title,
    required this.source,
    required this.date,
    required this.content,
    required this.comments,
  });
}