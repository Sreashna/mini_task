import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/post_controller.dart';
import '../widget/post_tile.dart';

class PostListView extends StatelessWidget {
  const PostListView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(PostController());

    return Scaffold(
      appBar: AppBar(title: const Text('Posts')),
      body: Obx(() {
        if (c.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (c.error.value.isNotEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.cloud_off, size: 64, color: Colors.grey),
                const SizedBox(height: 12),
                Text('Oops', style: Get.textTheme.headlineSmall),
                const SizedBox(height: 8),
                Text(c.error.value, textAlign: TextAlign.center, style: Get.textTheme.bodyLarge!.copyWith(color: Colors.grey)),
                const SizedBox(height: 16),
                ElevatedButton(onPressed: () => c.loadPosts(forceRefresh: true), child: const Text('Retry'))
              ]),
            ),
          );
        }

        return Column(
          children: [
            if (c.isOfflineShowing.value)
              MaterialBanner(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                content: const Text('You are offline. Showing cached data.'),
                actions: [
                  TextButton(onPressed: () {
                    c.loadPosts(forceRefresh: true);
                    ScaffoldMessenger.of(context).clearMaterialBanners();
                  }, child: const Text('Retry'))
                ],
              ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => c.loadPosts(forceRefresh: true),
                child: ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(),
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemCount: c.posts.length,
                  itemBuilder: (context, index) {
                    final post = c.posts[index];
                    return PostTile(post: post);
                  },
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
