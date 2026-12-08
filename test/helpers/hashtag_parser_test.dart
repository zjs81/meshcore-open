import 'package:flutter_linkify/flutter_linkify.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/coordinate_parser.dart';
import 'package:meshcore_open/helpers/hashtag_channel.dart';
import 'package:meshcore_open/helpers/hashtag_parser.dart';
import 'package:meshcore_open/models/channel.dart';
import 'package:meshcore_open/models/community.dart';

void main() {
  group('HashtagParser', () {
    List<String> tags(String text) =>
        HashtagParser.parse(text).map((match) => match.tag).toList();

    test('reads a hashtag and keeps the name without #', () {
      final matches = HashtagParser.parse('meet on #testing tonight');
      expect(matches, hasLength(1));
      expect(matches.single.tag, 'testing');
      expect(matches.single.raw, '#testing');
      expect(matches.single.start, 8);
    });

    test('ignores a bare # and trailing punctuation', () {
      expect(tags('just # here'), isEmpty);
      expect(tags('ends with #'), isEmpty);
      expect(tags('See #testing.'), ['testing']);
      expect(tags('See #testing,'), ['testing']);
      expect(tags('See #testing!'), ['testing']);
      expect(tags('See #testing?'), ['testing']);
      expect(tags('(#testing)'), ['testing']);
      expect(tags('"#Team"'), ['Team']);
    });

    test('keeps letters, numbers, underscore and hyphen', () {
      expect(tags('#Team_Net'), ['Team_Net']);
      expect(tags('#a-b'), ['a-b']);
      expect(tags('#123'), ['123']);
      expect(tags('#тест'), ['тест']);
      expect(tags('#testing-'), ['testing-']);
    });

    test('does not match inside a word or a doubled hash', () {
      expect(tags('C# and foo#bar'), isEmpty);
      expect(tags('##testing'), isEmpty);
      expect(tags('#_private'), isEmpty);
      expect(tags('#-nope'), isEmpty);
    });

    test('finds several hashtags', () {
      expect(tags('try #alpha then #beta.'), ['alpha', 'beta']);
    });

    test('does not match a hashtag inside a URL', () {
      expect(tags('https://example.com/path#testing'), isEmpty);
      expect(tags('http://example.com/#testing'), isEmpty);
      expect(tags('www.example.com/#testing'), isEmpty);
      expect(tags('example.com/#testing'), isEmpty);
      expect(tags('see #real and https://example.com/a#nope'), ['real']);
      expect(
        tags('https://www.openstreetmap.org/?mlat=1.0&mlon=2.0#map=16/1.0/2.0'),
        isEmpty,
      );
    });

    test('linkify leaves URL fragments as links, not hashtags', () {
      const url = 'https://example.com/trail#testing';
      final elements = CoordinateParser.linkifyWithCoordinates(
        'Go to $url or #testing.',
      );
      final hashtags = elements.whereType<HashtagElement>().toList();
      expect(hashtags, hasLength(1));
      expect(hashtags.single.tag, 'testing');
      expect(hashtags.single.text, '#testing');
      expect(elements.whereType<UrlElement>().single.text, url);
    });
  });

  group('HashtagChannelSpec', () {
    test('public name and key match Add Channel', () {
      final spec = HashtagChannelSpec.fromTag(' #Testing');
      expect(spec, isNotNull);
      expect(spec!.name, '#Testing');
      expect(spec.psk, Channel.derivePskFromHashtag('Testing'));
      expect(spec.psk, Channel.derivePskFromHashtag('#Testing'));
      expect(spec.isCommunity, isFalse);
    });

    test('community name and key match Add Channel', () {
      final community = Community.create(id: 'c1', name: 'Trail Club');
      final spec = HashtagChannelSpec.fromTag('#testing', community: community);
      expect(spec!.name, 'Trail Club #testing');
      expect(spec.psk, community.deriveCommunityHashtagPsk('testing'));
      expect(spec.psk, community.deriveCommunityHashtagPsk('#Testing'));
      expect(spec.psk, isNot(Channel.derivePskFromHashtag('testing')));
    });

    test('existing channel matches the same name and key', () {
      final spec = HashtagChannelSpec.fromTag('testing')!;
      final same = Channel(index: 4, name: '#testing', psk: spec.psk);
      final renamed = Channel(index: 5, name: 'old name', psk: spec.psk);
      final other = Channel(
        index: 6,
        name: '#testing',
        psk: Channel.derivePskFromHashtag('other'),
      );
      expect(
        findExistingHashtagChannel([other, renamed, same], spec)?.index,
        4,
      );
      expect(findExistingHashtagChannel([other, renamed], spec)?.index, 5);
      expect(findExistingHashtagChannel([other], spec), isNull);
    });
  });
}
