import 'package:flutter/material.dart';
import '../models/category.dart';
import '../widgets/category_card.dart';

class CategoryPage extends StatelessWidget {
  CategoryPage({super.key});

  final List<Category> categories = [
    Category(name: 'Politics', imageUrl: 'assets/images/politics.png'),
    Category(name: 'Business', imageUrl: 'assets/images/business.png'),
    Category(name: 'Economy', imageUrl: 'assets/images/economy.png'),
    Category(name: 'Sports', imageUrl: 'assets/images/sports.png'),
    Category(
      name: 'Entertainment',
      imageUrl: 'assets/images/entertainment.png',
    ),
    Category(name: 'Music', imageUrl: 'assets/images/music.png'),
    Category(name: 'Technology', imageUrl: 'assets/images/tech.png'),
    Category(name: 'Gaming', imageUrl: 'assets/images/gaming.png'),
    Category(name: 'Movies', imageUrl: 'assets/images/movie.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return CategoryCard(category: categories[index]);
        },
      ),
    );
  }
}
