import 'package:ehco_app/models/article.dart';
import 'package:ehco_app/models/comment.dart';
import 'package:ehco_app/pages/article/article_detail_page.dart';
import 'package:flutter/material.dart';

class CelebrityTimeline extends StatelessWidget {
  const CelebrityTimeline({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Year header
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            "2008",
            style: TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        // Expanded section with multiple headings and content
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // First category: Debut Album
                _buildCategoryBlock(context, "데뷔 앨범", [
                  ArticleData(
                    title: "EP Lost and Found 데뷔",
                    source: "스포티파이",
                    date: "08.09.23",
                    content:
                        "가수 아이유가 EP 'Lost and Found'로 데뷔했다. 이 앨범에는 '미아', '있잖아', '미운 오리' 등의 곡이 수록되어 있으며, 아이유의 청아한 목소리가 주목을 받고 있다.",
                    comments: [
                      CommentData(
                        username: "@jwu8760",
                        timeAgo: "3주 전",
                        text:
                            "아이유 첫번째 두번째 앨범 참 좋아했는데... 왜 이 곡을 못들어봤는지 모르겠음... 와우!",
                        upvotes: 10,
                      ),
                      CommentData(
                        username: "@fyi99iyi",
                        timeAgo: "3주 전",
                        text: "이런 노래가 있었나",
                        upvotes: 10,
                      ),
                    ],
                  ),
                  ArticleData(
                    title: "신인가수 아이유, 휘성 공연 게스트",
                    source: "세계일보",
                    date: "08.11.30",
                    content:
                        "'가요계의 떠오르는 샛별' 가수 아이유가 'R&B의 황태자' 휘성으로부터 러브콜을 받아 행복한 비명을 지르고 있다. 휘성은 자신의 전국투어 콘서트에 아이유를 게스트로 초청했다.",
                    comments: [
                      CommentData(
                        username: "@jjongs",
                        timeAgo: "3주 전",
                        text: "가만보면 뮤비나 노래나 상당히 고퀄인데 이때 왜 안뜬건지 의문",
                        upvotes: 10,
                      ),
                      CommentData(
                        username: "@jwu8760",
                        timeAgo: "3주 전",
                        text:
                            "아이유 첫번째 두번째 앨범 참 좋아했는데... 왜 이 곡을 못들어봤는지 모르겠음... 와우!",
                        upvotes: 10,
                      ),
                      CommentData(
                        username: "@fyi99iyi",
                        timeAgo: "3주 전",
                        text: "이런 노래가 있었나",
                        upvotes: 10,
                      ),
                    ],
                  ),
                ]),

                // Second category: Drama Appearances
                _buildCategoryBlock(context, "드라마 출연", [
                  ArticleData(
                    title: "드라마 '드림하이' 출연 확정",
                    source: "KBS 뉴스",
                    date: "08.10.15",
                    content:
                        "신인 가수 아이유가 KBS 2TV 새 드라마 '드림하이'에 출연을 확정했다. 연기는 처음이라는 아이유는 '긴장되지만 최선을 다하겠다'고 소감을 밝혔다.",
                    comments: [
                      CommentData(
                        username: "@k_drama_fan",
                        timeAgo: "3주 전",
                        text: "아이유 연기도 잘할 것 같아요! 기대됩니다.",
                        upvotes: 8,
                      ),
                    ],
                  ),
                  ArticleData(
                    title: "아이유, 첫 연기 도전 '설레고 두렵다'",
                    source: "연예뉴스",
                    date: "08.11.05",
                    content:
                        "가수 아이유가 처음으로 연기에 도전한다. 아이유는 '노래와는 또 다른 매력이 있는 연기에 도전하게 되어 설레고 두렵다'고 소감을 밝혔다.",
                    comments: [
                      CommentData(
                        username: "@actinglover",
                        timeAgo: "3주 전",
                        text: "아이돌 출신 배우들 중에 연기 잘하는 케이스가 드문데, 아이유는 어떨지 궁금하네요",
                        upvotes: 5,
                      ),
                    ],
                  ),
                ]),

                // Third category: Other News
                _buildCategoryBlock(context, "기타 소식", [
                  ArticleData(
                    title: "잊지 말고 다시 봐주세요... 2008 숨겨진 음반들",
                    source: "스타뉴스",
                    date: "08.12.19",
                    content:
                        "2008년 한 해 동안 출시된 음반 중 주목할 만한 신인들의 앨범을 소개합니다. 그 중 아이유의 'Lost and Found'는 특유의 청량한 음색으로 주목받고 있습니다.",
                    comments: [
                      CommentData(
                        username: "@musiclover",
                        timeAgo: "3주 전",
                        text: "정말 좋은 앨범이었는데 많이 알려지지 않아서 아쉬워요.",
                        upvotes: 12,
                      ),
                    ],
                  ),
                  ArticleData(
                    title: "[웰컴!2009 라이징 스타] 아이유, 2PM... 노래짱, 춤짱... 신인반란 \"큐\"",
                    source: "동아일보",
                    date: "08.12.22",
                    content:
                        "2009년에 주목해야 할 신인 가수들 중 단연 돋보이는 아이유. 아직 10대임에도 불구하고 뛰어난 가창력으로 음악팬들의 귀를 사로잡고 있다.",
                    comments: [
                      CommentData(
                        username: "@kpopstan",
                        timeAgo: "3주 전",
                        text: "아이유 성장 과정이 정말 놀라워요. 초창기부터 지켜봐 온 팬으로서 자랑스럽습니다!",
                        upvotes: 15,
                      ),
                    ],
                  ),
                ]),
              ],
            ),
          ),
        ),

        // Year navigation
        Container(
          padding: const EdgeInsets.fromLTRB(0, 10, 0, 35),
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: Colors.grey, width: 0.5)),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                "2008",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text("2009", style: TextStyle(color: Colors.grey)),
              Text("2010", style: TextStyle(color: Colors.grey)),
              Text("2011", style: TextStyle(color: Colors.grey)),
              Text("2012", style: TextStyle(color: Colors.grey)),
              Text("2013", style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ],
    );
  }

  // Build a category block that's tappable and navigates to detail page
  Widget _buildCategoryBlock(
    BuildContext context,
    String categoryTitle,
    List<ArticleData> articles,
  ) {
    // Create a function to navigate to the article detail page
    void navigateToDetailPage() {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder:
              (context) => ArticleDetailPage(
                category: categoryTitle,
                articles: articles,
              ),
        ),
      );
    }

    return GestureDetector(
      onTap: navigateToDetailPage,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16.0),
        // Using a transparent color to make the entire area tappable
        // without changing its appearance
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category header - make it look tappable with a row and icon
            Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 16.0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      categoryTitle,
                      style: const TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.grey[400],
                    size: 16,
                  ),
                ],
              ),
            ),

            // Preview of articles in this category (limited to 2)
            ...articles
                .take(2)
                .map(
                  (article) => _buildSimpleEventCard(
                    article.title,
                    article.source,
                    article.date,
                  ),
                ),

            // "View more" button if there are more than 2 articles
            if (articles.length > 2)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: Text("더보기 →", style: TextStyle(color: Colors.blue[300])),
              ),
          ],
        ),
      ),
    );
  }

  // Simple event card with tappable behavior
  Widget _buildSimpleEventCard(String title, String source, String date) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
      ),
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
    );
  }
}
