import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v3_codec.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v4_codec.dart';

const String _coffeeV3 =
    r'''im3:wZV"eLAAXLAAAA:CE"AABtuWQAAA5FEABAAAAAAAAAoz%ZSAdZ>MozAAJ=0m|MCtEmb$&F0kY$72gA8)0m$BCt0mb$nG0kb$72AAfz%ZSA8Moz%Z3BAAAAAAA''';
const String _coffeeV4 =
    r'''im4:dZI@@X"S[JQAAABAAA:CE"AA5F:CCAAA%F:CAAAAAAAAnz%Z3B6y%Z>MBAa$O=(ZaSN=dbS"Emb$&F0Eb$;GyWb$O=TDQ$O=lDC"%Z>MuW>Moz%ZAAA''';

void main() {
  test('vendored v3 codec decodes the coffee fixture', () {
    final image = MCOImageV3Codec().decodeText(_coffeeV3);
    expect(image.width, 16);
    expect(image.height, 16);
  });

  test('vendored v4 codec decodes the coffee fixture', () {
    final decoded = MCOImageV4Codec().decodeText(_coffeeV4);
    expect(decoded.document.width, 16);
    expect(decoded.document.height, 16);
  });
}
