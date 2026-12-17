import 'package:flutter/material.dart';
import 'tabs/albums_tab.dart';
import 'tabs/comments_tab.dart';
import 'tabs/photos_tab.dart';
import 'tabs/posts_tab.dart';
import 'tabs/todos_tab.dart';
import 'tabs/users_tab.dart';

const _forest = Color(0xFF294329);
const _sidebarColor = Color(0xFF403533);
const _cream = Color(0xFFFFF0D8);
const _muted = Color(0xFFD8C9B1);
const _ink = Color(0xFF483B38);

class HomePages extends StatefulWidget {
  const HomePages({super.key});

  @override
  State<HomePages> createState() => _HomePagesState();
}

class _HomePagesState extends State<HomePages> {
  int _selectedIndex = 0;

  static const _destinations = [
    _Destination('Posts', Icons.article_outlined),
    _Destination('Comments', Icons.chat_bubble_outline),
    _Destination('Albums', Icons.photo_library_outlined),
    _Destination('Photos', Icons.image_outlined),
    _Destination('Todos', Icons.task_alt),
    _Destination('Users', Icons.people_outline),
  ];

  late final List<Widget?> _pages = [
    const PostsTab(),
    null,
    null,
    null,
    null,
    null,
  ];

  Widget _pageFor(int index) {
    switch (index) {
      case 0:
        return const PostsTab();
      case 1:
        return const CommentsTab();
      case 2:
        return const AlbumsTab();
      case 3:
        return const PhotosTab();
      case 4:
        return const TodosTab();
      case 5:
        return const UsersTab();
      default:
        throw RangeError.index(index, _destinations);
    }
  }

  void _selectPage(int index) {
    setState(() {
      _pages[index] ??= _pageFor(index);
      _selectedIndex = index;
    });
  }

  void _showApiInfo() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _cream,
        title: const Text('JSONPlaceholder REST API'),
        content: const Text(
          'A free fake REST API for testing and prototyping.\n\n'
          'Base URL: https://jsonplaceholder.typicode.com',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _brand({bool compact = false}) {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: _forest,
            borderRadius: BorderRadius.circular(13),
          ),
          child: const Icon(Icons.data_object, color: _cream, size: 23),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              compact ? 'JSONPlaceholder' : 'API STUDIO',
              style: TextStyle(
                color: compact ? _ink : _cream,
                fontSize: 14,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              compact ? 'API DATA EXPLORER' : 'JSONPlaceholder',
              style: TextStyle(
                color: compact
                    ? const Color(0xFF806A58)
                    : _cream.withValues(alpha: 0.75),
                fontSize: 11,
                letterSpacing: 0.4,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _sidebar() {
    return Container(
      width: 246,
      color: _sidebarColor,
      padding: const EdgeInsets.fromLTRB(18, 22, 18, 18),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _brand(),
            const SizedBox(height: 42),
            const Padding(
              padding: EdgeInsets.only(left: 12, bottom: 12),
              child: Text(
                'WORKSPACE',
                style: TextStyle(
                  color: Color(0xFFC9BCA8),
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.1,
                ),
              ),
            ),
            for (var index = 0; index < _destinations.length; index++)
              _navItem(index),
            const SizedBox(height: 32),
            OutlinedButton.icon(
              onPressed: _showApiInfo,
              icon: const Icon(Icons.auto_awesome, size: 17),
              label: const Text('Explore public sample data'),
              style: OutlinedButton.styleFrom(
                foregroundColor: _cream,
                side: const BorderSide(color: Color(0xFF655752)),
                minimumSize: const Size.fromHeight(46),
                textStyle: const TextStyle(fontSize: 11),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _navItem(int index) {
    final destination = _destinations[index];
    final selected = _selectedIndex == index;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: selected ? _forest : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _selectPage(index),
          child: SizedBox(
            height: 48,
            child: Row(
              children: [
                if (selected)
                  Container(
                    width: 3,
                    height: 26,
                    decoration: BoxDecoration(
                      color: _cream,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  )
                else
                  const SizedBox(width: 3),
                const SizedBox(width: 13),
                Icon(
                  destination.icon,
                  size: 19,
                  color: selected ? _cream : const Color(0xFFC9BCA8),
                ),
                const SizedBox(width: 12),
                Text(
                  destination.label,
                  style: TextStyle(
                    color: selected ? _cream : const Color(0xFFC9BCA8),
                    fontSize: 13,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _topBar({required bool compact}) {
    return Container(
      height: 76,
      padding: EdgeInsets.symmetric(horizontal: compact ? 18 : 34),
      color: _cream,
      child: Row(
        children: [
          _brand(compact: true),
          const Spacer(),
          TextButton.icon(
            onPressed: _showApiInfo,
            icon: const Icon(Icons.cloud_done_outlined, size: 17),
            label: const Text('REST API'),
            style: TextButton.styleFrom(
              foregroundColor: _ink,
              backgroundColor: _muted,
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
              textStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
              shape: const StadiumBorder(),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: _muted,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              tooltip: 'About JSONPlaceholder',
              onPressed: _showApiInfo,
              icon: const Icon(Icons.person_outline, size: 20, color: _forest),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 850;
        return Scaffold(
          body: SafeArea(
            child: Row(
              children: [
                if (wide) _sidebar(),
                Expanded(
                  child: Column(
                    children: [
                      _topBar(compact: !wide),
                      Expanded(
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 1220),
                            child: IndexedStack(
                              index: _selectedIndex,
                              children: [
                                for (var index = 0;
                                    index < _destinations.length;
                                    index++)
                                  _pages[index] ?? const SizedBox.shrink(),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: wide
              ? null
              : NavigationBar(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: _selectPage,
                  backgroundColor: _cream,
                  indicatorColor: _muted,
                  labelBehavior:
                      NavigationDestinationLabelBehavior.onlyShowSelected,
                  destinations: [
                    for (final destination in _destinations)
                      NavigationDestination(
                        icon: Icon(destination.icon),
                        label: destination.label,
                      ),
                  ],
                ),
        );
      },
    );
  }
}

class _Destination {
  final String label;
  final IconData icon;

  const _Destination(this.label, this.icon);
}
