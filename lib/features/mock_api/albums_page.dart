import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import '../../app/widgets.dart';
import 'album_cover.dart';
import 'album_repository.dart';
import 'request_widgets.dart';

class AlbumsPage extends StatefulWidget {
  const AlbumsPage({super.key});

  @override
  State<AlbumsPage> createState() => _AlbumsPageState();
}

class _AlbumsPageState extends State<AlbumsPage>
    with RequestState<AlbumsPage, List<Album>> {
  final AlbumRepository _repository = albumRepository;

  @override
  Future<List<Album>> request() => _repository.all();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.albumsTitle)),
      body: Column(
        children: [
          const MockDataBanner(),
          RequestControls(network: _repository.network, onReload: reload),
          Expanded(
            child: requestBody(
              errorMessage: l10n.albumsError,
              builder: (albums) {
                if (albums.isEmpty) {
                  return Center(child: Text(l10n.albumsEmpty));
                }
                return ListView.builder(
                  itemCount: albums.length,
                  itemBuilder: (_, index) => _AlbumCard(albums[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _AlbumCard extends StatelessWidget {
  const _AlbumCard(this.album);

  final Album album;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Semantics(
              image: true,
              label: context.l10n.albumsCover(album.title),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CustomPaint(
                  key: ValueKey('albums-cover-${album.id}'),
                  size: const Size.square(76),
                  painter: AlbumCoverPainter(albumArt(album.id)),
                ),
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Text(
                album.title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
