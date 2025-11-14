import 'package:ehco_app/pages/profile/detail_saved_page.dart';
import 'package:flutter/material.dart';

class SavedPage extends StatelessWidget {
  const SavedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Saved content",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          // Make the cards tappable to navigate to detail page
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (context) => const DetailSavedPage(
                        name: "IU",
                        agency: "EDAM Entertainment",
                        birthdate: "1993.05.16",
                        tags: ["#Singer", "#Actress"],
                        imageUrl: "assets/images/iu.png",
                      ),
                ),
              );
            },
            child: const SavedProfileCard(
              name: "IU",
              agency: "EDAM Entertainment",
              birthdate: "1993.05.16",
              tags: ["#Singer", "#Actress"],
              savedCount: "+5",
              imageUrl: "assets/images/iu.png",
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (context) => const DetailSavedPage(
                        name: "Park Hae-soo",
                        agency: "BH Entertainment",
                        birthdate: "1981.11.21",
                        tags: ["#Actor"],
                        imageUrl: "assets/images/park_hae_soo.png",
                      ),
                ),
              );
            },
            child: const SavedProfileCard(
              name: "Park Hae-soo",
              agency: "BH Entertainment",
              birthdate: "1981.11.21",
              tags: ["#Actor"],
              savedCount: "+3",
              imageUrl: "assets/images/park_hae_soo.png",
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (context) => const DetailSavedPage(
                        name: "Lee Jung-jae",
                        agency: "Artist Company",
                        birthdate: "1972.12.15",
                        tags: ["#Actor"],
                        imageUrl: "assets/images/lee_jung_jae.png",
                      ),
                ),
              );
            },
            child: const SavedProfileCard(
              name: "Lee Jung-jae",
              agency: "Artist Company",
              birthdate: "1972.12.15",
              tags: ["#Actor"],
              savedCount: "+1",
              imageUrl: "assets/images/lee_jung_jae.png",
            ),
          ),
        ],
      ),
    );
  }
}

class SavedProfileCard extends StatelessWidget {
  final String name;
  final String agency;
  final String birthdate;
  final List<String> tags;
  final String savedCount;
  final String imageUrl;

  const SavedProfileCard({
    super.key,
    required this.name,
    required this.agency,
    required this.birthdate,
    required this.tags,
    required this.savedCount,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile Image
          ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: Container(
              width: 80,
              height: 80,
              color: Colors.grey[700],
              // In a real app, you would use Image.asset() or Image.network() here
              child: Image.asset(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Center(
                    child: Icon(
                      Icons.person,
                      size: 40,
                      color: Colors.grey[400],
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(width: 16),

          // Profile Information
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tags
                Wrap(
                  spacing: 8,
                  children:
                      tags
                          .map(
                            (tag) => Text(
                              tag,
                              style: TextStyle(
                                color: Colors.grey[500],
                                fontSize: 14,
                              ),
                            ),
                          )
                          .toList(),
                ),

                const SizedBox(height: 8),

                // Name
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      savedCount,
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                // Agency
                Text(
                  agency,
                  style: TextStyle(color: Colors.grey[500], fontSize: 14),
                ),

                const SizedBox(height: 4),

                // Birthdate
                Text(
                  birthdate,
                  style: TextStyle(color: Colors.grey[500], fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
