import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

void main() {
  runApp(const InstagramApp());
}

class InstagramApp extends StatelessWidget {
  const InstagramApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Instagram Explore',
      theme: ThemeData(
        primaryColor: Colors.white,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0.5,
        ),
        useMaterial3: true,
      ),
      home: const InstagramExploreScreen(),
    );
  }
}

class InstagramExploreScreen extends StatefulWidget {
  const InstagramExploreScreen({super.key});

  @override
  State<InstagramExploreScreen> createState() => _InstagramExploreScreenState();
}

class _InstagramExploreScreenState extends State<InstagramExploreScreen> {
  // DATA: Instagram Style Explore Posts
  final List<Map<String, dynamic>> instaPosts = [
    {
      'username': 'travel_junkie',
      'profilePic': 'https://i.pravatar.cc/150?img=1',
      'imageUrl': 'https://picsum.photos/id/1016/400/600',
      'likes': '1,204',
      'isVideo': false,
    },
    {
      'username': 'chef_master',
      'profilePic': 'https://i.pravatar.cc/150?img=2',
      'imageUrl': 'https://picsum.photos/id/1015/400/300',
      'likes': '850',
      'isVideo': true,
    },
    {
      'username': 'fitness_pro',
      'profilePic': 'https://i.pravatar.cc/150?img=3',
      'imageUrl': 'https://picsum.photos/id/1011/400/500',
      'likes': '2,300',
      'isVideo': false,
    },
    {
      'username': 'tech_reviews',
      'profilePic': 'https://i.pravatar.cc/150?img=4',
      'imageUrl': 'https://picsum.photos/id/1024/400/700',
      'likes': '15k',
      'isVideo': true,
    },
    {
      'username': 'nature_pics',
      'profilePic': 'https://i.pravatar.cc/150?img=5',
      'imageUrl': 'https://picsum.photos/id/1040/400/400',
      'likes': '900',
      'isVideo': false,
    },
    {
      'username': 'fashion_style',
      'profilePic': 'https://i.pravatar.cc/150?img=6',
      'imageUrl': 'https://picsum.photos/id/1050/400/650',
      'likes': '4,100',
      'isVideo': false,
    },
    {
      'username': 'art_gallery',
      'profilePic': 'https://i.pravatar.cc/150?img=7',
      'imageUrl': 'https://picsum.photos/id/1053/400/450',
      'likes': '3,405',
      'isVideo': false,
    },
    {
      'username': 'wanderlust',
      'profilePic': 'https://i.pravatar.cc/150?img=8',
      'imageUrl': 'https://picsum.photos/id/1062/400/550',
      'likes': '10k',
      'isVideo': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Explore',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.qr_code_scanner), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_horiz), onPressed: () {}),
        ],
      ),
      body: MasonryGridView.count(
        crossAxisCount: 2, // 2 columns para magmukhang explore page
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
        padding: const EdgeInsets.all(4),
        itemCount: instaPosts.length,
        itemBuilder: (context, index) {
          return _buildInstaCard(instaPosts[index]);
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        currentIndex: 1, // Explore tab
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search, size: 30), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined), label: 'Add'),
          BottomNavigationBarItem(icon: Icon(Icons.video_library_outlined), label: 'Reels'),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle_outlined), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildInstaCard(Map<String, dynamic> post) {
    return Stack(
      children: [
        // MAIN IMAGE
        ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: Image.network(
            post['imageUrl'],
            fit: BoxFit.cover,
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;
              return Container(
                height: 200,
                color: Colors.grey[100],
                child: const Center(child: CircularProgressIndicator(strokeWidth: 2, color: Colors.grey)),
              );
            },
          ),
        ),

        // VIDEO ICON (KUNG REEL/VIDEO ANG POST)
        if (post['isVideo'])
          const Positioned(
            top: 8,
            right: 8,
            child: Icon(Icons.play_circle_outline, color: Colors.white, size: 28),
          ),

        // OVERLAY DETAILS (USERNAME & LIKES)
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withOpacity(0.7),
                  Colors.transparent,
                ],
              ),
            ),
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 10,
                  backgroundImage: NetworkImage(post['profilePic']),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    post['username'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Icon(Icons.favorite, color: Colors.white, size: 12),
                const SizedBox(width: 2),
                Text(
                  post['likes'],
                  style: const TextStyle(color: Colors.white, fontSize: 11),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}