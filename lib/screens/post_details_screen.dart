import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/post_details_controller.dart';

class PostDetailsScreen extends GetView<PostDetailsController> {
  const PostDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        elevation: 0,
        title: const Text(
          "Post",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.post == null) {
          return const Center(child: Text("Post not found"));
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _postCard(),
            const SizedBox(height: 20),
            _commentsHeader(),
            const SizedBox(height: 10),
            _commentsList(),
          ],
        );
      }),
    );
  }

  Widget _postCard() {
    final post = controller.post!;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// Author Row
          Row(
            children: [
              const CircleAvatar(
                radius: 22,
                backgroundImage: AssetImage("assets/profile.png"),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  controller.user?.name ?? "Unknown User",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2196F3),
                  ),
                ),
              ),
              const Icon(Icons.more_vert, size: 20),
            ],
          ),

          const SizedBox(height: 16),

          /// Post Title
          Text(
            post.title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          /// Post Body
          Text(
            post.body,
            style: const TextStyle(
              height: 1.5,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  Widget _commentsHeader() {
    return Obx(() => Row(
      children: [
        const Text(
          "Comments",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          "(${controller.comments.length})",
          style: const TextStyle(color: Colors.grey),
        ),
      ],
    ));
  }

  Widget _commentsList() {
    return Obx(() {
      final comments = controller.comments;

      if (comments.isEmpty) {
        return const Padding(
          padding: EdgeInsets.only(top: 30),
          child: Center(child: Text("No comments yet")),
        );
      }

      return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: comments.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final comment = comments[index];

          return Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  blurRadius: 6,
                  color: Colors.black.withOpacity(0.04),
                )
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: const Color(0xFF2196F3),
                  foregroundColor: Colors.white,
                  child: Text(comment.email[0].toUpperCase()),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        comment.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        comment.body,
                        style: const TextStyle(height: 1.4),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      );
    });
  }
}