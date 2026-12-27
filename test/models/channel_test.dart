import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/channel.dart';

void main() {
  group('Channel.channelHash', () {
    test('matches first byte of SHA-256(psk) for various PSKs', () {
      final cases = <Channel>[
        Channel.fromHex(0, 'Public', Channel.publicChannelPsk),
        Channel(
          index: 1,
          name: '#trail',
          psk: Channel.derivePskFromHashtag('#trail'),
        ),
        Channel(
          index: 2,
          name: 'Private',
          psk: Uint8List.fromList(List<int>.generate(16, (i) => i * 13 + 7)),
        ),
        Channel.empty(3),
      ];

      for (final channel in cases) {
        final expected = crypto.sha256.convert(channel.psk).bytes[0];
        expect(channel.channelHash, expected);
        // Repeated reads return the same cached value.
        expect(channel.channelHash, expected);
      }
    });
  });
}
