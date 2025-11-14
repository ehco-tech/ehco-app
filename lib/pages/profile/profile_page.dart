import 'package:ehco_app/pages/support/customer_support_page.dart';
import 'package:ehco_app/pages/profile/saved_page.dart';
import 'package:ehco_app/pages/profile/settings_page.dart';
import 'package:ehco_app/services/firebase_service.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../widgets/profile_menu_item.dart';
import '../../widgets/interest_tag.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final FirebaseService _firebaseService = FirebaseService();

  String _username = 'USERNAME';
  String _email = '';
  String? _profileImageUrl;
  List<String> _interests = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData({bool forceRefresh = false}) async {
    // If we already have data, don't show loading indicator for cached data
    final bool showLoading = forceRefresh || _username == 'USERNAME';

    if (showLoading) {
      setState(() {
        _isLoading = true;
      });
    }

    try {
      // Get current user
      final User? currentUser = _firebaseService.getCurrentUser();

      if (currentUser != null) {
        // Set email from auth if not already set
        if (_email.isEmpty) {
          setState(() {
            _email = currentUser.email ?? '';
          });
        }

        // Get user data from Firestore using FirebaseService with cache
        final userData = await _firebaseService.getCurrentUserData(
          forceRefresh: forceRefresh,
        );

        if (userData != null) {
          setState(() {
            _username = userData['username'] ?? 'USERNAME';
            _profileImageUrl = userData['profileImageUrl'];

            // Get interests/categories
            if (userData['selectedCategories'] != null) {
              _interests = List<String>.from(userData['selectedCategories']);
            }
          });
        }
      }
    } catch (e) {
      debugPrint('Error loading user data: $e');
    } finally {
      if (showLoading) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Widget _buildProfileImage() {
    if (_isLoading) {
      return Container(
        width: 80,
        height: 80,
        decoration: const BoxDecoration(
          color: Colors.grey,
          shape: BoxShape.circle,
        ),
        child: const Center(
          child: SizedBox(
            width: 30,
            height: 30,
            child: CircularProgressIndicator(
              color: Colors.white,
              strokeWidth: 2,
            ),
          ),
        ),
      );
    }

    if (_profileImageUrl != null && _profileImageUrl!.isNotEmpty) {
      return Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          image: DecorationImage(
            image: NetworkImage(_profileImageUrl!),
            fit: BoxFit.cover,
          ),
        ),
      );
    } else {
      return Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          shape: BoxShape.circle,
        ),
        child: Icon(Icons.person, size: 40, color: Colors.grey[700]),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: RefreshIndicator(
        onRefresh: () => _loadUserData(forceRefresh: true),
        color: Colors.red,
        backgroundColor: Colors.grey[900],
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Search Bar
                Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Row(
                    children: [
                      const SizedBox(width: 12),
                      const Icon(Icons.search, color: Colors.grey),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: "Search anything you saved",
                            hintStyle: TextStyle(color: Colors.grey[400]),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 15,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Profile Section
                Center(
                  child: Column(
                    children: [
                      // Profile Image
                      _buildProfileImage(),

                      const SizedBox(height: 12),

                      // User Name
                      Text(
                        _isLoading ? "Loading..." : _username,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 4),

                      // User Email
                      Text(
                        _isLoading ? "Loading..." : _email,
                        style: TextStyle(color: Colors.grey[400], fontSize: 16),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                // Interest Section
                const Text(
                  "INTERESTS",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                // Interest Tags
                _isLoading
                    ? Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: CircularProgressIndicator(
                          color: Colors.red,
                          backgroundColor: Colors.grey[800],
                        ),
                      ),
                    )
                    : _interests.isEmpty
                    ? Text(
                      "No interests selected",
                      style: TextStyle(color: Colors.grey[400]),
                    )
                    : SizedBox(
                      height: 40,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _interests.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: InterestTag(label: _interests[index]),
                          );
                        },
                      ),
                    ),

                const SizedBox(height: 24),

                // Menu Items
                ProfileMenuItem(
                  icon: Icons.bookmark_outline,
                  title: "Saved",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SavedPage(),
                      ),
                    );
                  },
                ),

                ProfileMenuItem(
                  icon: Icons.settings_outlined,
                  title: "Settings",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SettingsPage(),
                      ),
                    );
                  },
                ),

                ProfileMenuItem(
                  icon: Icons.help_outline,
                  title: "Customer Support",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CustomerSupportPage(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 24),

                // Advertisement Banner
                Container(
                  width: double.infinity,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Center(
                    child: Text(
                      "AD",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
