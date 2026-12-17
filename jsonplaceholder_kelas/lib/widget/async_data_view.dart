import 'package:flutter/material.dart';

/// Reusable wrapper that handles 4 states automatically:
/// A. Loading  B. Error (with retry button)  C. Empty  D. Success
/// (total counter, scrollable list, pull-to-refresh).
class AsyncDataView<T> extends StatefulWidget {
  final Future<List<T>> Function() fetcher;
  final String label;
  final Widget Function(BuildContext context, T item) itemBuilder;

  const AsyncDataView({
    super.key,
    required this.fetcher,
    required this.label,
    required this.itemBuilder,
  });

  @override
  State<AsyncDataView<T>> createState() => _AsyncDataViewState<T>();
}

class _AsyncDataViewState<T> extends State<AsyncDataView<T>>
    with AutomaticKeepAliveClientMixin {
  late Future<List<T>> _future;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _future = widget.fetcher();
  }

  void _retry() {
    setState(() {
      _future = widget.fetcher();
    });
  }

  Future<void> _refresh() async {
    final f = widget.fetcher();
    setState(() => _future = f);
    try {
      await f;
    } catch (_) {
      // error is displayed by the FutureBuilder
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return FutureBuilder<List<T>>(
      future: _future,
      builder: (context, snapshot) {
        // A. Loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 16),
                Text('Memuat ${widget.label}...'),
              ],
            ),
          );
        }

        // B. Error
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.error_outline,
                      size: 56, color: Theme.of(context).colorScheme.error),
                  const SizedBox(height: 12),
                  Text(
                    '${snapshot.error}',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: _retry,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Coba Lagi'),
                  ),
                ],
              ),
            ),
          );
        }

        final items = snapshot.data ?? <T>[];

        // C. Empty
        if (items.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.inbox_outlined, size: 56, color: Colors.grey),
                const SizedBox(height: 12),
                Text('Data ${widget.label} kosong'),
              ],
            ),
          );
        }

        // D. Success
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total: ${widget.label} ${items.length}',
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const Text('Tarik ke bawah untuk refresh'),
                ],
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _refresh,
                child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: items.length,
                  itemBuilder: (context, i) =>
                      widget.itemBuilder(context, items[i]),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
