/// Pieces by square (`e4` → `P`) from the board field of [fen].
///
/// Kept separate from the board widget so move planning can use it without
/// importing Flutter.
Map<String, String> piecesFromFen(String fen) {
  final out = <String, String>{};
  final rows = fen.split(' ').first.split('/');
  for (var r = 0; r < rows.length && r < 8; r++) {
    final rank = 8 - r;
    var file = 0;
    for (final ch in rows[r].split('')) {
      final n = int.tryParse(ch);
      if (n != null) {
        file += n;
        continue;
      }
      if (file < 8) {
        out['${String.fromCharCode(97 + file)}$rank'] = ch;
      }
      file++;
    }
  }
  return out;
}
