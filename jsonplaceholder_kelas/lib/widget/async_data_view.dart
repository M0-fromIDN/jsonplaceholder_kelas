import 'package:flutter/material.dart';

const _cream = Color(0xFFFFF0D8);
const _muted = Color(0xFFD8C9B1);
const _forest = Color(0xFF294329);
const _ink = Color(0xFF483B38);

class AsyncDataView<T> extends StatefulWidget {
  final Future<List<T>> Function() fetcher;
  final String label;
  final String description;
  final IconData icon;
  final bool Function(T item, String query) matches;
  final Widget Function(BuildContext context, T item) itemBuilder;

  const AsyncDataView({
    super.key,
    required this.fetcher,
    required this.label,
    required this.description,
    required this.icon,
    required this.matches,
    required this.itemBuilder,
  });

  @override
  State<AsyncDataView<T>> createState() => _AsyncDataViewState<T>();
}

class _AsyncDataViewState<T> extends State<AsyncDataView<T>>
    with AutomaticKeepAliveClientMixin {
  final _searchController = TextEditingController();
  late Future<List<T>> _future;
  String _query = '';

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _future = widget.fetcher();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _reload() {
    setState(() => _future = widget.fetcher());
  }

  Future<void> _refresh() async {
    final nextFuture = widget.fetcher();
    setState(() => _future = nextFuture);
    try {
      await nextFuture;
    } catch (_) {
      // FutureBuilder displays the request error.
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return FutureBuilder<List<T>>(
      future: _future,
      builder: (context, snapshot) {
        final items = snapshot.data ?? <T>[];
        final filteredItems = items
            .where((item) => widget.matches(item, _query.trim().toLowerCase()))
            .toList();

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(26, 28, 26, 20),
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: _muted,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(widget.icon, color: _forest, size: 23),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.label,
                          style: const TextStyle(
                            color: _ink,
                            fontSize: 23,
                            fontWeight: FontWeight.w800,
                            height: 1.15,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.description,
                          style: const TextStyle(
                            color: Color(0xFF6D5E53),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: const BoxDecoration(
                      color: _cream,
                      borderRadius: BorderRadius.all(Radius.circular(30)),
                    ),
                    child: Text(
                      snapshot.hasData
                          ? '${filteredItems.length} items'
                          : '— items',
                      style: const TextStyle(
                        color: _ink,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(26, 0, 26, 18),
              child: Container(
                decoration: BoxDecoration(
                  color: _cream,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x14000000),
                      blurRadius: 16,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Cari ${widget.label.toLowerCase()}...',
                    hintStyle: const TextStyle(color: Color(0xFF816E5E)),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: Color(0xFF816E5E),
                    ),
                    suffixIcon: IconButton(
                      tooltip: 'Refresh ${widget.label}',
                      onPressed: _reload,
                      icon: const Icon(Icons.refresh, color: _forest),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                ),
              ),
            ),
            Expanded(
              child: _buildResults(
                snapshot: snapshot,
                items: filteredItems,
                onRefresh: _refresh,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildResults({
    required AsyncSnapshot<List<T>> snapshot,
    required List<T> items,
    required Future<void> Function() onRefresh,
  }) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(
        child: CircularProgressIndicator(color: _forest),
      );
    }

    if (snapshot.hasError) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off_outlined, size: 48, color: _forest),
              const SizedBox(height: 12),
              Text(
                'Tidak dapat memuat ${widget.label.toLowerCase()}',
                style: const TextStyle(
                  color: _ink,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${snapshot.error}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: _ink),
              ),
              const SizedBox(height: 14),
              FilledButton.icon(
                onPressed: _reload,
                icon: const Icon(Icons.refresh),
                label: const Text('Coba lagi'),
                style: FilledButton.styleFrom(backgroundColor: _forest),
              ),
            ],
          ),
        ),
      );
    }

    if (items.isEmpty) {
      return Center(
        child: Text(
          _query.isEmpty
              ? 'Data ${widget.label.toLowerCase()} kosong'
              : 'Tidak ada hasil untuk "$_query"',
          style: const TextStyle(color: _ink, fontSize: 15),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      color: _forest,
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(26, 2, 26, 28),
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: items.length,
        itemBuilder: (context, index) =>
            widget.itemBuilder(context, items[index]),
      ),
    );
  }
}
