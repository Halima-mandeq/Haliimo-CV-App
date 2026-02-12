import 'package:flutter/material.dart';

class FacebookClone extends StatelessWidget {
  const FacebookClone({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FacebookHome(),
    );
  }
}

class FacebookHome extends StatelessWidget {
  const FacebookHome({super.key});

  static const Color fbBlue = Color(0xFF1877F2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          "facebook",
          style: TextStyle(
            color: fbBlue,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          Icon(Icons.add_circle_outline, color: Colors.black, size: 26),
          SizedBox(width: 15),
          Icon(Icons.search, color: Colors.black, size: 26),
          SizedBox(width: 15),
          Stack(
            children: [
              Icon(Icons.message, color: Colors.black, size: 26),
              Positioned(
                right: 0,
                child: CircleAvatar(
                  radius: 8,
                  backgroundColor: Colors.red,
                  child: Text(
                    "1",
                    style: TextStyle(fontSize: 10, color: Colors.white),
                  ),
                ),
              )
            ],
          ),
          SizedBox(width: 10),
        ],
      ),

      body: ListView(
        children: const [
          TopTabs(),
          Divider(height: 1),

          CreatePostBar(),
          Divider(height: 1),

          StoriesRow(),
          Divider(height: 1),

          PostList(),
        ],
      ),
    );
  }
}

// TOP ICON TABS
class TopTabs extends StatelessWidget {
  const TopTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          const Icon(Icons.home, color: Colors.blue, size: 28),
          Icon(Icons.people_outline, color: Colors.grey[700], size: 28),
          Icon(Icons.ondemand_video, color: Colors.grey[700], size: 28),
          Icon(Icons.storefront_outlined, color: Colors.grey[700], size: 28),
          Stack(
            children: const [
              Icon(Icons.notifications_outlined, size: 28),
              Positioned(
                right: 0,
                child: CircleAvatar(
                  radius: 8,
                  backgroundColor: Colors.red,
                  child: Text(
                    "44",
                    style: TextStyle(fontSize: 10, color: Colors.white),
                  ),
                ),
              )
            ],
          ),
          const CircleAvatar(radius: 14),
        ],
      ),
    );
  }
}

// CREATE POST BAR
class CreatePostBar extends StatelessWidget {
  const CreatePostBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          const CircleAvatar(),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: "What's on your mind?",
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(color: Colors.blue),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Icon(Icons.photo, color: Colors.green),
        ],
      ),
    );
  }
}

// STORIES ROW
class StoriesRow extends StatelessWidget {
  const StoriesRow({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.grey[300],
                  child: const Icon(Icons.person, size: 30, color: Colors.white),
                ),
                const SizedBox(height: 5),
                Text("Story $index")
              ],
            ),
          );
        },
      ),
    );
  }
}

// MULTIPLE POSTS
class PostList extends StatelessWidget {
  const PostList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(3, (index) => const PostCard()),
    );
  }
}

// SINGLE POST CARD
class PostCard extends StatelessWidget {
  const PostCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                CircleAvatar(),
                SizedBox(width: 10),
                Text(
                  "Abdixaq abdule",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text(" sida ugu fuded lacag lagu sameyn karo"),
            const SizedBox(height: 10),
            Container(
              height: 150,
              color: Colors.grey[300],
              child: const Center(child: Text("Post Image")),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                Icon(Icons.thumb_up_alt_outlined),
                Icon(Icons.comment_outlined),
                Icon(Icons.share),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
