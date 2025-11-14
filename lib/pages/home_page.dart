import 'package:flutter/material.dart';
import '../widgets/news_card.dart';
import '../widgets/custom_search_bar.dart';
import '../widgets/custom_tab_bar.dart';
import '../widgets/following_tab.dart';
import '../models/news.dart';
import '../models/celebrity.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FocusNode _searchFocusNode = FocusNode();

  // Key for the HOT News ListView to maintain its scroll position
  final PageStorageKey _hotNewsKey = const PageStorageKey('hotNewsTab');
  // Key for the Following tab to maintain its scroll position
  final PageStorageKey _followingKey = const PageStorageKey('followingTab');

  // Create a PageStorageBucket to save scroll positions
  final PageStorageBucket _bucket = PageStorageBucket();

  // Sample news data
  final List<News> _newsItems = [
    News(
      title: "'오징어게임' 이정재 VS 박해수, 극과 극 캐릭터 스틸",
      source: "TVreport",
      timeAgo: "1시간 전",
      tags: ["박해수", "이정재"],
      imageUrl: "assets/images/squid_game.png",
    ),
    News(
      title: "한지민X박해수, 신비한 동물 '고래' 알린다…다큐 '고래와 나' 내레이션",
      source: "SBS 뉴스",
      timeAgo: "3시간 전",
      tags: ["박해수", "한지민"],
      imageUrl: "assets/images/whale_documentary.png",
    ),
    News(
      title: "전종서, 넷플릭스 '발레리나' 통해 보여준 새로운 얼굴",
      source: "아시아투데이",
      timeAgo: "이틀 전",
      tags: ["전종서"],
      imageUrl: "assets/images/ballerina.png",
    ),
  ];

  // Sample followed celebrities data
  final List<Celebrity> _followedCelebrities = [
    Celebrity(
      name: "이정재",
      news: [
        News(
          title: "이정재, \"모두 건강하세요\" 한국영화인원로회에 5천만 원 기부",
          source: "네이트뉴스",
          timeAgo: "4시간 전",
          tags: ["이정재"],
          imageUrl: "assets/images/lee_jung_jae_donation.png",
        ),
        News(
          title: "이정재, 안방 극장 복귀... '싸이코패스 다이어리' 출연 확정",
          source: "뉴스엔",
          timeAgo: "어제",
          tags: ["이정재"],
          imageUrl: "assets/images/lee_jung_jae_drama.png",
        ),
      ],
    ),
    Celebrity(
      name: "박해수",
      news: [
        News(
          title: "'고래와 나' 고래가 보내온 거대한 SOS, 무엇을 말하는가…배우 박해수가 내레이션",
          source: "한국강사신문",
          timeAgo: "3시간 전",
          tags: ["박해수"],
          imageUrl: "assets/images/park_hae_soo_whale.png",
        ),
        News(
          title: "박해수, 에미상 첫 노미네이트…한국 남자배우 최초",
          source: "YTN",
          timeAgo: "2일 전",
          tags: ["박해수"],
          imageUrl: "assets/images/park_hae_soo_emmy.png",
        ),
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(_handleTabChange);
  }

  @override
  void dispose() {
    _searchFocusNode.dispose();
    _tabController.removeListener(_handleTabChange);
    _tabController.dispose();
    super.dispose();
  }

  void _dismissKeyboard() {
    FocusScope.of(context).unfocus();
  }

  void _handleTabChange() {
    if (!_tabController.indexIsChanging) {
      _dismissKeyboard();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _dismissKeyboard,
      behavior: HitTestBehavior.translucent,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: PageStorage(
          bucket: _bucket,
          child: Column(
            children: [
              // Search Bar
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: GestureDetector(
                  onTap: () {
                    // Do nothing, just prevent propagation
                  },
                  child: CustomSearchBar(focusNode: _searchFocusNode),
                ),
              ),

              // Primary Tab Bar
              CustomTabBar(
                tabController: _tabController,
                onTap: _dismissKeyboard,
              ),

              const SizedBox(height: 15),

              // News List
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    // HOT News tab with key for scroll position persistence
                    ListView.builder(
                      key: _hotNewsKey,
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      itemCount: _newsItems.length,
                      itemBuilder: (context, index) {
                        return NewsCard(news: _newsItems[index]);
                      },
                    ),

                    // Following tab with key for scroll position persistence
                    FollowingTab(
                      key: _followingKey,
                      followedCelebrities: _followedCelebrities,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
