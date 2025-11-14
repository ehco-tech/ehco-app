import 'package:ehco_app/widgets/celebrity_timeline.dart';
import 'package:ehco_app/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

class CelebrityProfilePage extends StatelessWidget {
  final String name;
  final String agency;
  final String birthdate;
  final List<String> tags;
  final String imageUrl;

  const CelebrityProfilePage({
    super.key,
    required this.name,
    required this.agency,
    required this.birthdate,
    required this.tags,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight + 48), // AppBar + TabBar height
          child: Column(
            children: [
              // Use our custom AppBar with back button
              CustomAppBar(
                showBackButton: true,
              ),
              // TabBar moved here as part of the custom combined AppBar
              const TabBar(
                indicatorColor: Colors.white,
                tabs: [Tab(text: 'Profile'), Tab(text: 'Timeline')],
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Profile Tab
            _buildProfileTab(),

            // Timeline Tab (using the separate widget)
            const CelebrityTimeline(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileTab() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile image
          SizedBox(
            width: double.infinity,
            height: 500,
            child: Image.asset(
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
          ),

          // Celebrity name and bookmark button
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.bookmark, color: Colors.white),
                        onPressed: () {},
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.grey[800],
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.more_horiz, color: Colors.white),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Tags
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Wrap(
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
          ),

          const SizedBox(height: 24),

          // Profile details
          Container(
            margin: const EdgeInsets.all(16.0),
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                _buildProfileRow("Name", "이지은"),
                const SizedBox(height: 16),
                _buildProfileRow("Agency", agency),
                const SizedBox(height: 16),
                _buildProfileRow("Birthdate", birthdate),
                const SizedBox(height: 16),
                _buildProfileRow("Debut", "[Lost and Found] (2008)"),
              ],
            ),
          ),

          // SNS Section
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "SNS",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _buildSocialButton("Facebook", Icons.facebook),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildSocialButton("Youtube", Icons.play_arrow),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _buildSocialButton("X", Icons.close)),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildSocialButton("Instagram", Icons.camera_alt),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildSocialButton("Spotify", Icons.headset),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 16)),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildSocialButton(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white, width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 16)),
        ],
      ),
    );
  }
}
