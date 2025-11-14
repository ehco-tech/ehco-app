import 'package:flutter/material.dart';
import '../widgets/custom_search_bar.dart';
import 'celebrity/celebrity_profile_page.dart';
import '../widgets/celebrity_card.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  final FocusNode _searchFocusNode = FocusNode();
  bool _isSearching = false;
  String _searchQuery = '';

  // Keys for maintaining scroll position
  final PageStorageKey _searchResultsKey = const PageStorageKey(
    'searchResults',
  );
  final PageStorageKey _trendingKey = const PageStorageKey(
    'trendingCelebrities',
  );
  final PageStorageBucket _bucket = PageStorageBucket();

  // Sample celebrity data
  final List<Map<String, dynamic>> celebrities = [
    {
      'name': 'Park Hae-soo',
      'agency': 'BH Entertainment',
      'birthdate': '1993.03.23',
      'tags': ['Actor'],
      'imageUrl': 'assets/images/park_hae_soo.png',
    },
    {
      'name': 'Lee Jung-jae',
      'agency': 'Artist Company',
      'birthdate': '1966.03.06',
      'tags': ['Actor', 'Model'],
      'imageUrl': 'assets/images/lee_jung_jae.png',
    },
    {
      'name': 'IU',
      'agency': 'EDAM Entertainment',
      'birthdate': '1993.05.16',
      'tags': ['Singer', 'Actress'],
      'imageUrl': 'assets/images/iu.png',
    },
  ];

  @override
  void initState() {
    super.initState();
    _searchFocusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _searchFocusNode.removeListener(_onFocusChange);
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isSearching = _searchFocusNode.hasFocus;
    });
  }

  // Filter celebrities based on search query
  List<Map<String, dynamic>> get _filteredCelebrities {
    if (_searchQuery.isEmpty) {
      return [];
    }

    return celebrities.where((celebrity) {
      return celebrity['name'].toString().toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageStorage(
        bucket: _bucket,
        child: Column(
          children: [
            // Search header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Row(
                children: [
                  Expanded(
                    child: CustomSearchBar(
                      focusNode: _searchFocusNode,
                      onSearch: (query) {
                        setState(() {
                          _searchQuery = query;
                        });
                      },
                    ),
                  ),
                  if (_isSearching)
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: GestureDetector(
                        onTap: () {
                          _searchFocusNode.unfocus();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                        child: const Icon(Icons.close, color: Colors.white),
                      ),
                    ),
                ],
              ),
            ),

            // Search results or trending list with preserved scroll position
            Expanded(
              child:
                  _searchQuery.isNotEmpty
                      ? _buildSearchResults()
                      : _buildTrendingCelebrities(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchResults() {
    if (_filteredCelebrities.isEmpty) {
      return const Center(
        child: Text("No results found", style: TextStyle(color: Colors.white)),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            '"$_searchQuery"에 대한 검색 ${_filteredCelebrities.length}건',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            key: _searchResultsKey,
            itemCount: _filteredCelebrities.length,
            itemBuilder: (context, index) {
              final celebrity = _filteredCelebrities[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: CelebrityCard(
                  name: celebrity['name'],
                  agency: celebrity['agency'],
                  birthdate: celebrity['birthdate'],
                  tags: List<String>.from(celebrity['tags']),
                  imageUrl: celebrity['imageUrl'],
                  onTap: () => _navigateToCelebrityProfile(celebrity),
                  onBookmarkTap: () {
                    // Bookmark functionality
                  },
                  onMoreTap: () {
                    // More options functionality
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTrendingCelebrities() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Trending Now",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              key: _trendingKey,
              itemCount: celebrities.length,
              itemBuilder: (context, index) {
                final celebrity = celebrities[index];
                return CelebrityCard(
                  name: celebrity['name'],
                  agency: celebrity['agency'],
                  birthdate: celebrity['birthdate'],
                  tags: List<String>.from(celebrity['tags']),
                  imageUrl: celebrity['imageUrl'],
                  onTap: () => _navigateToCelebrityProfile(celebrity),
                  onBookmarkTap: () {
                    // Bookmark functionality
                  },
                  onMoreTap: () {
                    // More options functionality
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToCelebrityProfile(Map<String, dynamic> celebrity) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (context) => CelebrityProfilePage(
              name: celebrity['name'],
              agency: celebrity['agency'],
              birthdate: celebrity['birthdate'],
              tags: List<String>.from(celebrity['tags']),
              imageUrl: celebrity['imageUrl'],
            ),
      ),
    );
  }
}
