import 'package:flutter/material.dart';
import '../../model/posts.dart';
import '../../service/api_service.dart';
import '../../widget/async_data_view.dart';
import '../../widget/post_widget.dart';

class PostsTab extends StatelessWidget {
  const PostsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return AsyncDataView<Posts>(
      label: 'Posts',
      description: 'Cerita dan pembaruan terbaru dari komunitas.',
      icon: Icons.article_outlined,
      fetcher: ApiService.fetchPosts,
      matches: (post, query) =>
          '${post.id} ${post.userId} ${post.title} ${post.body}'
              .toLowerCase()
              .contains(query),
      itemBuilder: (context, item) => PostWidget(posts: item),
    );
  }
}
