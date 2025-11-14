import 'package:flutter/material.dart';
import '../celebrity/celebrity_profile_page.dart'; // Import the CelebrityProfilePage

class DetailSavedPage extends StatelessWidget {
  final String name;
  final String agency;
  final String birthdate;
  final List<String> tags;
  final String imageUrl;

  const DetailSavedPage({
    super.key,
    required this.name,
    required this.agency,
    required this.birthdate,
    required this.tags,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: CustomScrollView(
        slivers: [
          // Custom app bar with image
          SliverAppBar(
            expandedHeight: 300.0,
            floating: false,
            pinned: true,
            backgroundColor: Colors.black,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Profile image
                  Image.asset(
                    imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[900],
                        child: Center(
                          child: Icon(
                            Icons.person,
                            size: 100,
                            color: Colors.grey[400],
                          ),
                        ),
                      );
                    },
                  ),
                  // Gradient overlay for better text visibility
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.7),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Profile content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tags
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children:
                        tags
                            .map(
                              (tag) => Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.grey[800],
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  tag,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                  ),

                  const SizedBox(height: 16),

                  // Name with profile button
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      // Added profile button
                      Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: TextButton.icon(
                          icon: const Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 18,
                          ),
                          label: const Text(
                            'Profile',
                            style: TextStyle(color: Colors.white, fontSize: 14),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) => CelebrityProfilePage(
                                      name: name,
                                      agency: agency,
                                      birthdate: birthdate,
                                      tags: tags,
                                      imageUrl: imageUrl,
                                    ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Agency
                  Row(
                    children: [
                      const Icon(Icons.business, color: Colors.grey, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        agency,
                        style: TextStyle(color: Colors.grey[400], fontSize: 16),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Birthdate
                  Row(
                    children: [
                      const Icon(Icons.cake, color: Colors.grey, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        birthdate,
                        style: TextStyle(color: Colors.grey[400], fontSize: 16),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // News Section
                  const Text(
                    "Recent News",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // News items
                  _buildNewsItem(
                    title: "휘성 공연 게스트",
                    source: "세계일보",
                    date: "08.11.30",
                    imageUrl: "assets/images/news1.png",
                  ),

                  const SizedBox(height: 16),

                  _buildNewsItem(
                    title: "잊지 말고 다시 봐주세요... 2008 숨겨진 음반들",
                    source: "스타뉴스",
                    date: "08.12.19",
                    imageUrl: "assets/images/news2.png",
                  ),

                  const SizedBox(height: 16),

                  _buildNewsItem(
                    title: "[웰컴!2009 라이징 스타] 아이유, 2PM... 노래짱, 춤짱... 신인반란",
                    source: "동아일보",
                    date: "08.12.22",
                    imageUrl: "assets/images/news3.png",
                  ),

                  const SizedBox(height: 16),

                  // Discography Section
                  const Text(
                    "Discography",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  _buildAlbumItem(
                    title: "EP Lost and Found",
                    date: "08.09.23",
                    imageUrl: "assets/images/album1.png",
                  ),

                  const SizedBox(height: 50), // Extra space at the bottom
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNewsItem({
    required String title,
    required String source,
    required String date,
    required String imageUrl,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // News image
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: 80,
              height: 80,
              child: Image.asset(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[800],
                    child: const Icon(Icons.image, color: Colors.grey),
                  );
                },
              ),
            ),
          ),

          const SizedBox(width: 16),

          // News text content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    Text(
                      source,
                      style: TextStyle(color: Colors.grey[400], fontSize: 14),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      date,
                      style: TextStyle(color: Colors.grey[400], fontSize: 14),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlbumItem({
    required String title,
    required String date,
    required String imageUrl,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Album cover
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: 80,
              height: 80,
              child: Image.asset(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[800],
                    child: const Icon(Icons.album, color: Colors.grey),
                  );
                },
              ),
            ),
          ),

          const SizedBox(width: 16),

          // Album text content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  "Released: $date",
                  style: TextStyle(color: Colors.grey[400], fontSize: 14),
                ),
              ],
            ),
          ),

          // Play button
          IconButton(
            icon: const Icon(
              Icons.play_circle_filled,
              color: Colors.white,
              size: 40,
            ),
            onPressed: () {
              // Play functionality would go here
            },
          ),
        ],
      ),
    );
  }
}
