# zxing-wasm

QR code decoder for browsers without BarcodeDetector. mobile_scanner loads it from jsDelivr unless the app gives another URL; `lib/widgets/qr_scanner_widget.dart` points it here.

- `3.1.6/index.js` and `3.1.6/zxing_reader.wasm`: `dist/iife/reader/index.js` and `dist/reader/zxing_reader.wasm` from the npm package [zxing-wasm 3.1.6](https://www.npmjs.com/package/zxing-wasm/v/3.1.6) (tarball integrity `sha512-mU7UNuvl+hOT+nlSOQTMHZ2tM8lRMsbjDIp5IO/+HmBl/FOq77q0OSZPJ3cm42A9c1MKU6Uve67FiGdkhsrT9g==`). The last two lines of `index.js` are added: they load `zxing_reader.wasm` from the same folder instead of jsDelivr.
- `LICENSE`: zxing-wasm (MIT), from the npm package.
- `LICENSE-zxing-cpp`: zxing-cpp (Apache-2.0), which zxing-wasm compiles to WebAssembly. From [zxing-cpp at commit 2c3dcfe](https://github.com/zxing-cpp/zxing-cpp/blob/2c3dcfeffa7878950a58c1703c86774a428b0c91/LICENSE), the version zxing-wasm 3.1.6 builds.

`pubspec.yaml` pins mobile_scanner to an exact version because these files must match the zxing-wasm version it loads. When mobile_scanner is updated to a version that loads another zxing-wasm version, `test/widgets/qr_web_decoder_test.dart` fails: put that version's files in a new folder, add the two lines again and update the URL in `qr_scanner_widget.dart`.
