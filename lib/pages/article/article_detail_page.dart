import 'package:ehco_app/models/article.dart';
import 'package:ehco_app/models/comment.dart';
import 'package:flutter/material.dart';

class ArticleDetailPage extends StatefulWidget {
  final String category;
  final List<ArticleData> articles;

  const ArticleDetailPage({
    super.key,
    required this.category,
    required this.articles,
  });

  @override
  State<ArticleDetailPage> createState() => _ArticleDetailPageState();
}

class _ArticleDetailPageState extends State<ArticleDetailPage> {
  final TextEditingController _commentController = TextEditingController();
  int _selectedArticleIndex = 0;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedArticle = widget.articles[_selectedArticleIndex];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.category,
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Article list scrollable horizontally
          _buildArticleSelector(),
          
          // Current article in view
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Selected article display
                  _buildArticleView(selectedArticle),
                  
                  // Comments section
                  _buildCommentsSection(selectedArticle),
                ],
              ),
            ),
          ),
          
          // Comment input field
          _buildCommentInput(),
        ],
      ),
    );
  }

  Widget _buildArticleSelector() {
    return Container(
      height: 100,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: widget.articles.length,
        itemBuilder: (context, index) {
          final article = widget.articles[index];
          final isSelected = index == _selectedArticleIndex;
          
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedArticleIndex = index;
              });
            },
            child: Container(
              width: 300,
              margin: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: isSelected ? Colors.grey[800] : Colors.grey[900],
                borderRadius: BorderRadius.circular(12),
                border: isSelected 
                    ? Border.all(color: Colors.red, width: 2) 
                    : null,
              ),
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    article.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        article.source,
                        style: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        article.date,
                        style: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildArticleView(ArticleData article) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            article.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                article.source,
                style: TextStyle(color: Colors.grey[400], fontSize: 14),
              ),
              const SizedBox(width: 8),
              Text(
                article.date,
                style: TextStyle(color: Colors.grey[400], fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Article content
          Text(
            article.content,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
          const SizedBox(height: 20),
          // Action buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildActionButton(Icons.thumb_up_outlined, ''),
              _buildActionButton(Icons.thumb_down_outlined, ''),
              _buildActionButton(Icons.download_outlined, ''),
              _buildActionButton(Icons.share_outlined, ''),
            ],
          ),
          const Divider(color: Colors.grey, height: 40),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return SizedBox(
      width: 40,
      child: Column(
        children: [
          Icon(icon, color: Colors.white),
          if (label.isNotEmpty)
            Text(
              label,
              style: TextStyle(color: Colors.grey[400], fontSize: 12),
            ),
        ],
      ),
    );
  }

  Widget _buildCommentsSection(ArticleData article) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '댓글',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ...article.comments.map((comment) => _buildCommentItem(comment)),
        ],
      ),
    );
  }

  Widget _buildCommentItem(CommentData comment) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.grey[700],
                radius: 20,
                child: const Icon(Icons.person, color: Colors.white),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    comment.username,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  Text(
                    comment.timeAgo,
                    style: TextStyle(color: Colors.grey[400], fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            comment.text,
            style: const TextStyle(color: Colors.white, fontSize: 14),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _buildVoteButton(Icons.arrow_upward, comment.upvotes.toString()),
              const SizedBox(width: 12),
              _buildVoteButton(Icons.arrow_downward, ''),
              const SizedBox(width: 12),
              IconButton(
                icon: const Icon(Icons.message_outlined, color: Colors.white, size: 18),
                onPressed: () {},
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          const Divider(color: Colors.grey, height: 16),
        ],
      ),
    );
  }

  Widget _buildVoteButton(IconData icon, String count) {
    return Row(
      children: [
        IconButton(
          icon: Icon(icon, color: Colors.white, size: 18),
          onPressed: () {},
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
        if (count.isNotEmpty)
          Text(
            count,
            style: const TextStyle(color: Colors.white, fontSize: 14),
          ),
      ],
    );
  }

  Widget _buildCommentInput() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey, width: 0.5)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.grey[700],
            radius: 16,
            child: const Icon(Icons.person, color: Colors.white, size: 16),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _commentController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: '댓글 달기',
                hintStyle: TextStyle(color: Colors.grey[400]),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[800],
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(Icons.send, color: Colors.white),
            onPressed: () {
              if (_commentController.text.isNotEmpty) {
                // Add comment logic
                _commentController.clear();
              }
            },
          ),
        ],
      ),
    );
  }
}