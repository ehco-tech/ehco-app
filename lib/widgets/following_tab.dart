import 'package:flutter/material.dart';
import '../models/news.dart';
import '../models/celebrity.dart';

class FollowingTab extends StatefulWidget {
  // List of celebrities that the user follows
  final List<Celebrity> followedCelebrities;

  const FollowingTab({super.key, required this.followedCelebrities});

  @override
  State<FollowingTab> createState() => _FollowingTabState();
}

class _FollowingTabState extends State<FollowingTab>
    with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    // Important: Call super.build for AutomaticKeepAliveClientMixin
    super.build(context);

    // If the user is not following any celebrities
    if (widget.followedCelebrities.isEmpty) {
      return const Center(
        child: Text(
          "You are not following any content",
          style: TextStyle(color: Colors.white54),
        ),
      );
    }

    return ListView.builder(
      itemCount: widget.followedCelebrities.length,
      itemBuilder: (context, index) {
        final celebrity = widget.followedCelebrities[index];
        return CelebrityNewsSection(
          // Unique key for each celebrity section
          key: ValueKey('celebrity_section_${celebrity.name}'),
          celebrity: celebrity,
        );
      },
    );
  }

  @override
  bool get wantKeepAlive => true;
}

class CelebrityNewsSection extends StatefulWidget {
  final Celebrity celebrity;

  const CelebrityNewsSection({super.key, required this.celebrity});

  @override
  State<CelebrityNewsSection> createState() => _CelebrityNewsSectionState();
}

class _CelebrityNewsSectionState extends State<CelebrityNewsSection>
    with AutomaticKeepAliveClientMixin {
  // Create a ScrollController with a unique key
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Important: Call super.build for AutomaticKeepAliveClientMixin
    super.build(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Celebrity tag header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '#${widget.celebrity.name}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),

        // Horizontal news list for this celebrity
        SizedBox(
          height: 240, // Increased height to avoid overflow
          child: ListView.builder(
            // Use the ScrollController
            controller: _scrollController,
            // Use a PageStorageKey with a unique identifier
            key: PageStorageKey('celebrity_news_${widget.celebrity.name}'),
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            itemCount: widget.celebrity.news.length,
            itemBuilder: (context, index) {
              return CelebrityNewsCard(
                // Unique key for each news card
                key: ValueKey('news_${widget.celebrity.name}_$index'),
                news: widget.celebrity.news[index],
              );
            },
          ),
        ),

        const SizedBox(height: 16), // Space between celebrity sections
        const Divider(height: 1, color: Colors.grey),
      ],
    );
  }

  @override
  bool get wantKeepAlive => true;
}

class CelebrityNewsCard extends StatelessWidget {
  final News news;

  const CelebrityNewsCard({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300, // Fixed width for the card
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min, // Important: Use minimum space needed
        children: [
          // News image
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            child: Image.asset(
              news.imageUrl,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 150,
                  color: Colors.grey[800],
                  child: const Center(
                    child: Icon(Icons.image, color: Colors.white54),
                  ),
                );
              },
            ),
          ),

          // News content
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize:
                  MainAxisSize.min, // Important: Use minimum space needed
              children: [
                // News title - limited to 2 lines to prevent overflow
                Text(
                  news.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),

                // News source and time
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        news.source,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.grey[400], fontSize: 12),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      news.timeAgo,
                      style: TextStyle(color: Colors.grey[400], fontSize: 12),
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
}
