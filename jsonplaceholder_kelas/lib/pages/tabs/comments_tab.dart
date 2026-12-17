import 'package:flutter/material.dart';
import '../../model/comments.dart';
import '../../service/api_service.dart';
import '../../widget/async_data_view.dart';
import '../../widget/comment_widget.dart';

class CommentsTab extends StatelessWidget {
  const CommentsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return AsyncDataView<Comments>(
      label: 'Comments',
      description: 'Percakapan yang menanggapi setiap post.',
      icon: Icons.chat_bubble_outline,
      fetcher: ApiService.fetchComments,
      matches: (comment, query) =>
          '${comment.id} ${comment.postId} ${comment.name} '
                  '${comment.email} ${comment.body}'
              .toLowerCase()
              .contains(query),
      itemBuilder: (context, item) => CommentWidget(comments: item),
    );
  }
}
