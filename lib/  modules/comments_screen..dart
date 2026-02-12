import 'package:c1220566/%20%20modules/Comment.dar.dart';
import 'package:c1220566/%20%20modules/Comment_page.dart';
import 'package:flutter/material.dart';


class CommentsScreen extends StatelessWidget {
  const CommentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Comments')),
      body: FutureBuilder<List<Comment>>(
        future: CommentService.fetchComments(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Error loading data'));
          }

          final comments = snapshot.data ?? [];

          return ListView.builder(
            itemCount: comments.length,
            itemBuilder: (context, index) {
              final comment = comments[index];

              return ListTile(
                leading: CircleAvatar(
                  child: Text(comment.id.toString()),
                ),
                title: Text(comment.name),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(comment.email, style: const TextStyle(fontSize: 12)),
                    const SizedBox(height: 4),
                    Text(comment.body),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
