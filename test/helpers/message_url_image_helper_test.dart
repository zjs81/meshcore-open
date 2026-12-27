import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:meshcore_open/helpers/message_url_image_helper.dart';

void main() {
  group('MessageUrlImageHelper', () {
    tearDown(() {
      MessageUrlImageHelper.httpClient = null;
      MessageUrlImageHelper.imageVerifier = null;
      MessageUrlImageHelper.clearCachesForTesting();
      MessageUrlImageHelper.loadLinkImages.value = true;
    });

    void mockPyxPage(String id) {
      MessageUrlImageHelper.httpClient = MockClient((request) async {
        expect(request.url.toString(), 'https://pyx.li/?i=$id');
        return http.Response(
          '<html><body><img src="/i/$id.jpg"></body></html>',
          200,
          headers: {'content-type': 'text/html; charset=utf-8'},
        );
      });
    }

    test('parses short pyx ids', () async {
      mockPyxPage('RzmdkTsE');
      final attachment = await MessageUrlImageHelper.parse(
        'my picture: https://pyx.li/?i=RzmdkTsE text',
      );

      expect(attachment, 'https://pyx.li/i/RzmdkTsE.jpg');
    });

    test('parses direct pyx image urls', () async {
      mockPyxPage('Cd1KFiwu');
      final attachment = await MessageUrlImageHelper.parse(
        'https://pyx.li/?i=Cd1KFiwu',
      );

      expect(attachment, 'https://pyx.li/i/Cd1KFiwu.jpg');
    });

    test('parses provider-hosted ipfs links', () async {
      final attachment = await MessageUrlImageHelper.parse(
        'my picture: https://uneven-plum-tarantula.myfilebase.com/ipfs/bafybeibq75ws6nwk6wi473dch42wwy6woyj4dwdfy7nfz3buqx2caieoly text',
      );

      expect(attachment, isNotNull);
      expect(
        attachment,
        'https://uneven-plum-tarantula.myfilebase.com/ipfs/bafybeibq75ws6nwk6wi473dch42wwy6woyj4dwdfy7nfz3buqx2caieoly',
      );
    });

    test('resolves ipfs cid links with the default Filebase gateway', () async {
      expect(
        await MessageUrlImageHelper.parse(
          'my picture: ipfs://bafybeibq75ws6nwk6wi473dch42wwy6woyj4dwdfy7nfz3buqx2caieoly text',
        ),
        'https://ipfs.filebase.io/ipfs/bafybeibq75ws6nwk6wi473dch42wwy6woyj4dwdfy7nfz3buqx2caieoly',
      );
      expect(
        await MessageUrlImageHelper.parse(
          'my picture: ipfs:bafybeibq75ws6nwk6wi473dch42wwy6woyj4dwdfy7nfz3buqx2caieoly text',
        ),
        'https://ipfs.filebase.io/ipfs/bafybeibq75ws6nwk6wi473dch42wwy6woyj4dwdfy7nfz3buqx2caieoly',
      );
    });

    test('uses the configured public gateway for direct ipfs cid urls', () async {
      final attachment = await MessageUrlImageHelper.parse(
        'ipfs://bafybeibq75ws6nwk6wi473dch42wwy6woyj4dwdfy7nfz3buqx2caieoly',
        publicGateway: 'https://gateway.example.com',
      );

      expect(
        attachment,
        'https://gateway.example.com/ipfs/bafybeibq75ws6nwk6wi473dch42wwy6woyj4dwdfy7nfz3buqx2caieoly',
      );
    });

    test(
      'does not resolve ipfs cid links when the download gateway is empty',
      () async {
        final attachment = await MessageUrlImageHelper.parse(
          'ipfs://bafybeibq75ws6nwk6wi473dch42wwy6woyj4dwdfy7nfz3buqx2caieoly',
          publicGateway: '',
        );

        expect(attachment, isNull);
      },
    );

    test('parses http image urls', () async {
      final attachment = await MessageUrlImageHelper.parse(
        'see this image https://example.com/picture.png?size=large additional text',
      );

      expect(attachment, isNotNull);
      expect(attachment, 'https://example.com/picture.png?size=large');
    });

    test('trims trailing sentence punctuation from parsed URLs', () async {
      expect(
        await MessageUrlImageHelper.parse(
          'Check https://example.com/photo.jpg?v=1...?!',
        ),
        'https://example.com/photo.jpg?v=1',
      );
      expect(
        await MessageUrlImageHelper.parse(
          'Look at ipfs://bafybeibq75ws6nwk6wi473dch42wwy6woyj4dwdfy7nfz3buqx2caieoly,;',
        ),
        'https://ipfs.filebase.io/ipfs/bafybeibq75ws6nwk6wi473dch42wwy6woyj4dwdfy7nfz3buqx2caieoly',
      );
      expect(
        await MessageUrlImageHelper.parse(
          'See https://gateway.example.com/ipfs/abc123!:?',
        ),
        'https://gateway.example.com/ipfs/abc123',
      );
    });

    test('extracts og:image from ibb.co share pages', () async {
      MessageUrlImageHelper.httpClient = MockClient((request) async {
        expect(request.url.toString(), 'https://ibb.co/abc123');
        return http.Response(
          '<html><head><META name="x" PROPERTY=\'OG:IMAGE\' content=\'https://i.ibb.co/xyz/photo.png?a=1&amp;b=2\'></head></html>',
          200,
        );
      });

      final attachment = await MessageUrlImageHelper.parse(
        'Shared photo: https://ibb.co/abc123!',
      );
      expect(attachment, 'https://i.ibb.co/xyz/photo.png?a=1&b=2');
    });

    test('returns null for plain text', () async {
      expect(await MessageUrlImageHelper.parse('hello world'), isNull);
    });

    test('detects supported image URLs without resolving them', () {
      expect(
        MessageUrlImageHelper.hasPotentialImageUrl(
          'https://pyx.li/?i=RzmdkTsE',
        ),
        isTrue,
      );
      expect(
        MessageUrlImageHelper.hasPotentialImageUrl('hello world'),
        isFalse,
      );
    });

    test('returns null for non-image ipfs gateway URL', () async {
      final attachment = await MessageUrlImageHelper.parseVerified(
        'https://lime-famous-rat-748.mypinata.cloud/ipfs/bafybeih3jqv36rsxqx7yw3k3ixhganrevrk7xmcxgkr2zuzjegxdytb3nq',
      );

      expect(attachment, isNull);
    });

    test('fetches nothing when loading link images is off', () async {
      MessageUrlImageHelper.loadLinkImages.value = false;
      MessageUrlImageHelper.httpClient = MockClient((request) async {
        fail('Unexpected request to ${request.url}');
      });

      for (final text in [
        'https://pyx.li/?i=RzmdkTsE',
        'https://ibb.co/abc123',
        'ipfs://bafybeigdyrzt5sfp7udm7hu76uh7y26nf3efuylqabf3oclgtqy55fbzdi',
        'https://example.com/photo.png',
      ]) {
        expect(await MessageUrlImageHelper.parse(text), isNull);
        expect(await MessageUrlImageHelper.parseVerified(text), isNull);
        expect(
          await MessageUrlImageHelper.parseVerifiedForMessage('m1', text),
          isNull,
        );
      }
    });

    group('verified image cache', () {
      test(
        'caps entries at max size and evicts least-recently-used URL',
        () async {
          final calls = <String, int>{};
          MessageUrlImageHelper.imageVerifier = (url) async {
            calls[url] = (calls[url] ?? 0) + 1;
            return true;
          };

          final cap = MessageUrlImageHelper.maxVerifiedImageCacheEntries;
          String urlFor(int i) => 'https://example.com/img_$i.png';

          for (var i = 0; i < cap; i++) {
            expect(
              await MessageUrlImageHelper.parseVerified(urlFor(i)),
              urlFor(i),
            );
          }
          expect(MessageUrlImageHelper.verifiedImageCacheLength, cap);

          // Refresh recency on the oldest entry (urlFor(0)) so urlFor(1) becomes LRU.
          expect(
            await MessageUrlImageHelper.parseVerified(urlFor(0)),
            urlFor(0),
          );
          expect(calls[urlFor(0)], 1);

          // Inserting one more URL evicts urlFor(1), keeping urlFor(0) cached.
          expect(
            await MessageUrlImageHelper.parseVerified(urlFor(cap)),
            urlFor(cap),
          );
          expect(MessageUrlImageHelper.verifiedImageCacheLength, cap);

          // urlFor(0) is still a cache hit.
          expect(
            await MessageUrlImageHelper.parseVerified(urlFor(0)),
            urlFor(0),
          );
          expect(calls[urlFor(0)], 1);

          // urlFor(1) was evicted and must be re-verified.
          expect(
            await MessageUrlImageHelper.parseVerified(urlFor(1)),
            urlFor(1),
          );
          expect(calls[urlFor(1)], 2);
        },
      );

      test(
        'deduplicates concurrent in-flight verifications with LRU refresh',
        () async {
          final completer = Completer<bool>();
          var verifyCalls = 0;
          MessageUrlImageHelper.imageVerifier = (_) {
            verifyCalls++;
            return completer.future;
          };

          const url = 'https://example.com/inflight.png';
          final first = MessageUrlImageHelper.parseVerified(url);
          final second = MessageUrlImageHelper.parseVerified(url);
          await Future<void>.delayed(Duration.zero);

          expect(verifyCalls, 1);
          expect(MessageUrlImageHelper.verifiedImageCacheLength, 1);

          completer.complete(true);
          expect(await first, url);
          expect(await second, url);
          expect(verifyCalls, 1);
        },
      );

      test(
        'evicts failed and errored verifications so subsequent calls retry',
        () async {
          var attempt = 0;
          MessageUrlImageHelper.imageVerifier = (_) async {
            attempt++;
            if (attempt == 1) return false;
            if (attempt == 2) throw StateError('network error');
            return true;
          };

          const url = 'https://example.com/flaky.png';
          expect(await MessageUrlImageHelper.parseVerified(url), isNull);
          expect(MessageUrlImageHelper.verifiedImageCacheLength, 0);

          await expectLater(
            MessageUrlImageHelper.parseVerified(url),
            throwsStateError,
          );
          expect(MessageUrlImageHelper.verifiedImageCacheLength, 0);

          expect(await MessageUrlImageHelper.parseVerified(url), url);
          expect(MessageUrlImageHelper.verifiedImageCacheLength, 1);
          expect(attempt, 3);
        },
      );

      test('evicted in-flight failure does not remove a newer cache entry', () async {
        final firstCompleter = Completer<bool>();
        final secondCompleter = Completer<bool>();
        var targetCalls = 0;
        const targetUrl = 'https://example.com/target.png';

        MessageUrlImageHelper.imageVerifier = (url) {
          if (url == targetUrl) {
            targetCalls++;
            return targetCalls == 1
                ? firstCompleter.future
                : secondCompleter.future;
          }
          return Future<bool>.value(true);
        };

        final firstCall = MessageUrlImageHelper.parseVerified(targetUrl);
        await Future<void>.delayed(Duration.zero);

        // Fill the cache to evict the in-flight entry for targetUrl.
        final cap = MessageUrlImageHelper.maxVerifiedImageCacheEntries;
        for (var i = 0; i < cap; i++) {
          await MessageUrlImageHelper.parseVerified(
            'https://example.com/filler_$i.png',
          );
        }

        // Start a fresh verification for targetUrl while firstCompleter is still pending.
        final secondCall = MessageUrlImageHelper.parseVerified(targetUrl);
        await Future<void>.delayed(Duration.zero);
        expect(targetCalls, 2);

        // Completing the evicted first future with false must not evict secondCompleter.
        firstCompleter.complete(false);
        expect(await firstCall, isNull);

        secondCompleter.complete(true);
        expect(await secondCall, targetUrl);

        // Subsequent call should hit the cached second verification, not call verifier again.
        expect(await MessageUrlImageHelper.parseVerified(targetUrl), targetUrl);
        expect(targetCalls, 2);
      });
    });
  });
}
