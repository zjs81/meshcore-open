# MCOimg / MCOtxt third-party notices

This directory records the provenance of the vendored MCOimg codecs and the
MCOtxt model data bundled with MeshCore Open.

## Source

- Upstream repository: `https://github.com/HDDen/meshcore-open`
- Pinned revision: `fe375741226588440e268002b4975349b2e95ffe`
  (`Delay sending messsage UI fix`)
- License: MIT (see `LICENSE` beside this file, copied
  verbatim from the pinned revision).

The MCOimg v3/v4 codecs and the MCOtxt runtime are MIT-licensed. The upstream
reference documents state that their Dart implementations are authoritative when
the prose specification and the code disagree; we vendor the code rather than
re-implement it.

## Vendored files

Copied byte-faithfully from the pinned revision, then adapted only where noted:

### MCOimg codecs — `lib/helpers/mcoimg/`

- `mcoimg_v3_codec.dart`
- `mcoimg_v4_codec.dart`
- `mcoimg_v4_model.dart`
- `mcoimg_types.dart`
- `mcoimg_palette.dart`
- `mcoimg_dynamic_palettes.dart`
- `channel_app_data_helper.dart`

Local modifications (kept to a minimum, and the only edits):

1. `mcoimg_v4_codec.dart`: the import of the MCOtxt runtime was rewritten from
   `../MCOtxt/mcotxt.dart` to `../../MCOtxt/mcotxt.dart` to match this
   repository's directory layout.
2. `channel_app_data_helper.dart`: the import of
   `../connector/meshcore_protocol.dart` was removed and the `maxChannelDataLength`
   constant (`165`) is declared locally, so the vendored codec stays
   self-contained. The live transport budget helper
   (`lib/services/mcoimg/mcoimg_transport.dart`) re-derives the effective
   limit from the connected radio and uses the smaller of the two.
3. `mcoimg_v4_codec.dart`: decode budgets for untrusted payloads. Repeat and
   group commands let a few bits expand into many figures, and the number of
   raster layers is limited only by input length, so the decoder now enforces
   the limits in `MCOImageV4DecodeLimits` (one constants block at the top of
   the file) through a per-decode `_V4DecodeBudget`:
   - at most 16,384 figures in total, counting group nodes and every repeated
     copy;
   - at most 65,536 path points and 8,192 text runes in total, copies included;
   - at most 262,144 raster-layer pixels across all layers (four full 256x256
     layers);
   - groups nested at most 8 deep.

   Repeats (`REPEAT_LAST`, `REPEAT_SHORT`, `REPEAT_BACK`, `REPEAT_COLOR_RUN`,
   top level and inside groups) charge the full cost of the copied figure,
   multiplied by the run count, before any copy is built. Newly read figures
   are charged as they are read. Exceeding a limit throws the codec's existing
   `MCOImageInvalidPayloadException`. `_readExtendedCommand` gained the
   `budget` and `groupDepth` parameters for this; wire format and encoder are
   unchanged.

The v3 codec and the MCOtxt runtime need no budget changes: v3 canvases are
capped at 256x256, and every MCOtxt symbol consumes at least two input bits.

### MCOtxt runtime — `lib/MCOtxt/`

Copied unchanged from `lib/MCOtxt/` at the pinned revision:

- `bit_reader.dart`, `bit_writer.dart`, `mcotxt.dart`, `mcotxt_codec.dart`,
  `mcotxt_errors.dart`, `mcotxt_frame.dart`, `mcotxt_options.dart`,
  `mcotxt_result.dart`
- `models/mcotxt_model.dart`, `models/mcotxt_model_registry.dart`,
  `models/punctuation.dart`
- `models/generated/v1/model_{en,ru,uk,be,de,fr,it}.dart`

The generated tables carry the upstream wire hashes. The upstream
`tools/MCOtxt/generated/model_manifest.json` at the pinned revision lists the
same hashes; for example EN is
`55988b3bb2a000adf6e768a8541df5a25fec1628b4ec661a10b577e3af8b3770`.

## MCOtxt model-data provenance

The generated `model_*.dart` tables are produced by the upstream project's own
MCOtxt trainer under the same repository and license (`tools/MCOtxt/`, Python
Unicode database 15.1.0). They are static symbol-ranking tables, not
downloaded weights, and they require no network or model download at runtime.

**Open verification item:** the upstream manifest (`frozen: true`,
`modelGeneration: 0`) is the authoritative description of the tables. Before
this bundling is considered release-final, regenerate the tables with the
pinned upstream tooling and confirm the runtime hash check
(`verify_runtime_models.py`) passes, to independently confirm the tables were
produced by that pipeline.

## Scope

Only the codec and runtime dependency closure is vendored. The upstream fork's
chat system, settings, MCMP changes and editor UI are deliberately **not**
copied. MeshCore Open's own transport, chat integration, editor and optimizer
live under `lib/services/mcoimg/`, `lib/models/mcoimg/`, `lib/widgets/mcoimg/`
and `lib/screens/mcoimg_editor_screen.dart` and are original work.
