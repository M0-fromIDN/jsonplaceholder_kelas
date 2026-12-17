import 'package:flutter/material.dart';
import 'package:jsonplaceholder_kelas/pages/tabs/albums_tab.dart';
import 'package:jsonplaceholder_kelas/pages/tabs/comments_tab.dart';
import 'package:jsonplaceholder_kelas/pages/tabs/photos_tab.dart';
import 'package:jsonplaceholder_kelas/pages/tabs/posts_tab.dart';
import 'package:jsonplaceholder_kelas/pages/tabs/todos_tab.dart';
import 'package:jsonplaceholder_kelas/pages/tabs/users_tab.dart';

class HomePages extends StatelessWidget {
  const HomePages({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('JSONPlaceholder'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(icon: Icon(Icons.article), text: 'Posts'),
              Tab(icon: Icon(Icons.comment), text: 'Comments'),
              Tab(icon: Icon(Icons.album), text: 'Albums'),
              Tab(icon: Icon(Icons.photo), text: 'Photos'),
              Tab(icon: Icon(Icons.checklist), text: 'Todos'),
              Tab(icon: Icon(Icons.people), text: 'Users'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            PostsTab(),
            CommentsTab(),
            AlbumsTab(),
            PhotosTab(),
            TodosTab(),
            UsersTab(),
          ],
        ),
      ),
    );
  }
}
