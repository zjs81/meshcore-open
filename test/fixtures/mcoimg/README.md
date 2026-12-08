# MCOimg upstream fixtures

Test data copied unchanged from the MCO Advanced fork, so our vendored codec is
checked against the reference corpus.

- Repository: `https://github.com/HDDen/meshcore-open`
- Commit: `fe375741226588440e268002b4975349b2e95ffe` (the revision our codec is
  pinned to; see `third_party/mcoimg/NOTICE.md`). The same files are unchanged
  on the `rename-mco-advanced` branch.
- Licence: MIT (`LICENSE` at that commit, "Copyright (c) 2025 zjs81"; the full
  text is in `third_party/mcoimg/LICENSE`).

| File | Upstream path | Contents |
|---|---|---|
| `v3-js-decoder-fixtures.json` | `docs/mcoimg-js/tests/v3-js-decoder-fixtures.json` | 39 hand-built v3 bodies covering every block algorithm, container, scan order, palette descriptor and transparency, with the expected pixels |
| `v3-js-encoder-fixtures.json` | `docs/mcoimg-js/tests/v3-js-encoder-fixtures.json` | 6 encoder inputs with the JS encoder's winning body, app payload and `im3:` text |

Upstream's v2 (`im:`) fixtures are not copied: MeshCore Open does not vendor
the v2 codec. There are no v4 fixture files at this commit.

Tests that use these files: `test/services/mcoimg_upstream_fixtures_test.dart`.
Ported upstream Dart tests: `test/services/mcoimg_upstream_v3_codec_test.dart`,
`test/services/mcoimg_upstream_v4_text_test.dart` and
`test/services/mcoimg_upstream_mcotxt_test.dart`.
