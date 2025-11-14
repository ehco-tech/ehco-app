import 'package:ehco_app/pages/explore_page.dart';
import 'package:ehco_app/pages/profile/profile_page.dart';
import 'package:ehco_app/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'home_page.dart';
import 'category_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 1; // Default to Home (index 1)

  // Create persistent page keys for each page
  final List<PageStorageKey> _pageKeys = [
    const PageStorageKey('categoryPage'),
    const PageStorageKey('homePage'),
    const PageStorageKey('explorePage'),
    const PageStorageKey('profilePage'),
  ];

  // Keep instances of your pages to maintain their state
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();

    // Initialize pages with keys
    _pages = [
      KeepAlivePage(key: _pageKeys[0], child: CategoryPage()),
      KeepAlivePage(key: _pageKeys[1], child: const HomePage()),
      KeepAlivePage(key: _pageKeys[2], child: const ExplorePage()),
      KeepAlivePage(key: _pageKeys[3], child: const ProfilePage()),
    ];
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      // Use IndexedStack instead of PageView to keep all pages alive
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        unselectedItemColor: Colors.grey,
        selectedItemColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: "Category",),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: "Explore"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
        onTap: _onTabTapped,
      ),
    );
  }
}

// A wrapper widget that keeps its child alive when not visible
class KeepAlivePage extends StatefulWidget {
  final Widget child;

  const KeepAlivePage({super.key, required this.child});

  @override
  KeepAlivePageState createState() => KeepAlivePageState();
}

class KeepAlivePageState extends State<KeepAlivePage>
    with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    // Must call super.build to ensure keep alive functionality works
    super.build(context);
    return widget.child;
  }

  @override
  bool get wantKeepAlive => true;
}
