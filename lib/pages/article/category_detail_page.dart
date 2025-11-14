import 'package:ehco_app/models/category.dart';
import 'package:ehco_app/models/news.dart';
import 'package:ehco_app/widgets/news_card.dart';
import 'package:flutter/material.dart';

class CategoryDetailPage extends StatelessWidget {
  final Category category;

  const CategoryDetailPage({super.key, required this.category});

  // Mock news data - in a real app, you would fetch this based on the category
  List<News> _getNewsForCategory(String categoryName) {
    // This is just sample data - you would replace this with actual data fetching logic
    return [
      News(
        title: 'Breaking news about $categoryName',
        imageUrl: 'assets/images/${categoryName.toLowerCase()}_news1.png',
        source: 'Daily News',
        timeAgo: '2 hours ago',
        tags: [categoryName.toLowerCase(), 'trending'],
      ),
      News(
        title: 'Latest updates on $categoryName developments',
        imageUrl: 'assets/images/${categoryName.toLowerCase()}_news2.png',
        source: 'News Network',
        timeAgo: '4 hours ago',
        tags: [categoryName.toLowerCase(), 'update'],
      ),
      News(
        title: '$categoryName special report: What you need to know',
        imageUrl: 'assets/images/${categoryName.toLowerCase()}_news3.png',
        source: 'Global Report',
        timeAgo: '6 hours ago',
        tags: [categoryName.toLowerCase(), 'report'],
      ),
      News(
        title: 'Analysis: The future of $categoryName',
        imageUrl: 'assets/images/${categoryName.toLowerCase()}_news4.png',
        source: 'Analyst Daily',
        timeAgo: '12 hours ago',
        tags: [categoryName.toLowerCase(), 'analysis'],
      ),
      News(
        title: 'Opinion: Why $categoryName matters today',
        imageUrl: 'assets/images/${categoryName.toLowerCase()}_news5.png',
        source: 'Opinion Today',
        timeAgo: '1 day ago',
        tags: [categoryName.toLowerCase(), 'opinion'],
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final newsList = _getNewsForCategory(category.name);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          category.name,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: ListView.builder(
        itemCount: newsList.length,
        itemBuilder: (context, index) {
          return NewsCard(news: newsList[index]);
        },
      ),
    );
  }
}
