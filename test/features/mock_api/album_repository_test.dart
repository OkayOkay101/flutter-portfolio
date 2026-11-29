import 'package:flutter_portfolio/features/mock_api/album_repository.dart';
import 'package:flutter_portfolio/features/mock_api/mock_network.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  InMemoryAlbumRepository repository() =>
      InMemoryAlbumRepository(network: MockNetwork(delay: Duration.zero));

  test('albums have unique ids and titles', () async {
    final albums = await repository().all();
    expect(albums, isNotEmpty);
    expect(albums.map((a) => a.id).toSet().length, albums.length);
    expect(albums.every((a) => a.title.trim().isNotEmpty), isTrue);
  });

  test('a failed request succeeds on retry', () async {
    final albums = repository()..network.failNext.value = true;
    await expectLater(albums.all(), throwsA(isA<MockRequestException>()));
    expect(await albums.all(), isNotEmpty);
  });

  test('cover art is the same every time and differs between albums', () {
    expect(albumArt(3), albumArt(3));
    final hues = {for (var id = 1; id <= 12; id++) albumArt(id).hue};
    expect(hues.length, 12);
  });

  test('cover art values stay in their ranges, even for odd ids', () {
    for (final id in [0, 1, -5, 12, 1000000]) {
      final art = albumArt(id);
      expect(art.hue, inInclusiveRange(0, 359.999), reason: '$id');
      expect(art.rings, inInclusiveRange(2, 5), reason: '$id');
    }
  });
}
