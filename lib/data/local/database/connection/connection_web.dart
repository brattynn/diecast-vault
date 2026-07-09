import 'package:drift/drift.dart';

/// Web storage is intentionally out of scope for this MVP. Wiring it up
/// would require drift's wasm/IndexedDB backend and shipping a sqlite3.wasm
/// asset; the app compiles for web but the database layer throws here so
/// this gap is explicit rather than silently broken.
QueryExecutor openConnection() {
  throw UnsupportedError(
    'Local storage on web is not implemented in this MVP. See README for the planned '
    'drift wasm/IndexedDB integration.',
  );
}
