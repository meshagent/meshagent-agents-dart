import 'dart:convert';

import 'regex_worker_native.dart'
    if (dart.library.js_interop) 'regex_worker_web.dart'
    as worker;

const _maxPatternBytes = 4096;
const _maxInputBytes = 8 * 1024 * 1024;
const _maxItems = 100000;

/// Compile and search one batch outside the caller's isolate/event loop.
/// Startup, compilation and all matches share a two-second deadline.
Future<List<int>> regexMatchingIndices(String pattern, List<String> texts) {
  if (pattern.length > _maxPatternBytes ||
      utf8.encode(pattern).length > _maxPatternBytes) {
    throw ArgumentError('regular expression pattern exceeds 4096 bytes');
  }
  if (texts.length > _maxItems) {
    throw ArgumentError('regular expression input limit exceeded');
  }
  var remaining = _maxInputBytes;
  for (final text in texts) {
    if (text.length > remaining) {
      throw ArgumentError('regular expression input limit exceeded');
    }
    remaining -= utf8.encode(text).length;
    if (remaining < 0) {
      throw ArgumentError('regular expression input limit exceeded');
    }
  }
  return worker.searchBatch(pattern, texts);
}
