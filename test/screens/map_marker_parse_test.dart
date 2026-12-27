import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/marker_message.dart';

void main() {
  test('parseMarkerText accepts in-range coordinates', () {
    final payload = parseMarkerText('m:45.5,-122.6|Camp|x');
    expect(payload, isNotNull);
    expect(payload!.position.latitude, 45.5);
    expect(payload.position.longitude, -122.6);
    expect(payload.label, 'Camp');
  });

  test('parseMarkerText rejects out-of-range coordinates', () {
    expect(parseMarkerText('m:999,999|x|'), isNull);
    expect(parseMarkerText('m:90.1,0|x|'), isNull);
    expect(parseMarkerText('m:0,-180.5|x|'), isNull);
    expect(parseMarkerText('m:-90,180|edge|'), isNotNull);
  });

  test('parseMarkerText trims whitespace and supports embedded markers', () {
    final trimmed = parseMarkerText('  m:45.5,-122.6| Base Camp | red  \n');
    expect(trimmed, isNotNull);
    expect(trimmed!.position.latitude, 45.5);
    expect(trimmed.position.longitude, -122.6);
    expect(trimmed.label, 'Base Camp');
    expect(trimmed.flags, 'red');

    final prefixed = parseMarkerText('Meet here: m:12.34,56.78||');
    expect(prefixed, isNotNull);
    expect(prefixed!.position.latitude, 12.34);
    expect(prefixed.position.longitude, 56.78);
    expect(prefixed.label, '');
    expect(prefixed.flags, '');
  });

  test('parseMarkerText rejects non-marker and malformed strings', () {
    expect(parseMarkerText(''), isNull);
    expect(parseMarkerText('hello world'), isNull);
    expect(parseMarkerText('M:45.5,-122.6|Camp|x'), isNull);
    expect(parseMarkerText('m:45.5,-122.6|Camp'), isNull);
    expect(parseMarkerText('m:1.2.3,4.5|Camp|x'), isNull);
    expect(parseMarkerText('m:abc,def|Camp|x'), isNull);
  });
}
