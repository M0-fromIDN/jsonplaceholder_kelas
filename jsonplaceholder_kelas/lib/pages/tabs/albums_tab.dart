import 'package:flutter/material.dart';
import '../../model/albums.dart';
import '../../service/api_service.dart';
import '../../widget/album_widget.dart';
import '../../widget/async_data_view.dart';

class AlbumsTab extends StatelessWidget {
  const AlbumsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return AsyncDataView<Albums>(
      label: 'Albums',
      description: 'Koleksi album foto milik setiap pengguna.',
      icon: Icons.photo_library_outlined,
      fetcher: ApiService.fetchAlbums,
      matches: (album, query) => '${album.id} ${album.userId} ${album.title}'
          .toLowerCase()
          .contains(query),
      itemBuilder: (context, item) => AlbumWidget(albums: item),
    );
  }
}
