import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/gif_helper.dart';

void main() {
  group('GifHelper', () {
    test('parses short g:ID format with optional surrounding whitespace', () {
      expect(GifHelper.parseGif('g:xT9IgG50Fb7Mi0prBC'), 'xT9IgG50Fb7Mi0prBC');
      expect(GifHelper.parseGif('  g:abc_123-XYZ  \n'), 'abc_123-XYZ');
      expect(GifHelper.parseGif(GifHelper.encodeGif('test_id-1')), 'test_id-1');
    });

    test('parses direct media.giphy.com URLs', () {
      expect(
        GifHelper.parseGif(
          'https://media.giphy.com/media/xT9IgG50Fb7Mi0prBC/giphy.gif',
        ),
        'xT9IgG50Fb7Mi0prBC',
      );
      expect(
        GifHelper.parseGif(
          'http://media.giphy.com/media/abc_123-XYZ/giphy.gif',
        ),
        'abc_123-XYZ',
      );
      expect(
        GifHelper.parseGif('media.giphy.com/media/noScheme_1/giphy.gif'),
        'noScheme_1',
      );
    });

    test('parses giphy.com/gifs page URLs with or without title and slash', () {
      expect(
        GifHelper.parseGif('https://giphy.com/gifs/xT9IgG50Fb7Mi0prBC'),
        'xT9IgG50Fb7Mi0prBC',
      );
      expect(
        GifHelper.parseGif(
          'https://giphy.com/gifs/funny-cat-video-xT9IgG50Fb7Mi0prBC/',
        ),
        'xT9IgG50Fb7Mi0prBC',
      );
      expect(
        GifHelper.parseGif('http://giphy.com/gifs/some-title-abc_123'),
        'abc_123',
      );
      expect(GifHelper.parseGif('giphy.com/gifs/plainId99/'), 'plainId99');
    });

    test('returns null for non-GIF text and malformed formats', () {
      expect(GifHelper.parseGif(''), isNull);
      expect(GifHelper.parseGif('hello world'), isNull);
      expect(GifHelper.parseGif('g:'), isNull);
      expect(GifHelper.parseGif('G:abc123'), isNull);
      expect(GifHelper.parseGif('g:abc 123'), isNull);
      expect(GifHelper.parseGif('check g:abc123'), isNull);
      expect(
        GifHelper.parseGif('https://media.giphy.com/media/abc123/other.gif'),
        isNull,
      );
      expect(GifHelper.parseGif('https://example.com/gifs/cat-abc123'), isNull);
      expect(
        GifHelper.parseGif('https://giphy.com/gifs/cat-abc123?foo=bar'),
        isNull,
      );
    });
  });
}
