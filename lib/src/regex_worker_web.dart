import 'dart:async';
import 'dart:js_interop';

import 'package:web/web.dart' as web;

// Patterns and text travel as structured data, never interpolated into code.
const _source = r'''
self.onmessage = (event) => {
  try {
    const regex = new RegExp(event.data.pattern);
    const matches = [];
    event.data.texts.forEach((text, i) => {
      if (regex.test(text)) matches.push(i);
    });
    self.postMessage({matches});
  } catch (error) {
    self.postMessage({error: String(error)});
  }
};
''';

Future<List<int>> searchBatch(String pattern, List<String> texts) async {
  final url = web.URL.createObjectURL(
    web.Blob([_source.toJS].toJS, web.BlobPropertyBag(type: 'text/javascript')),
  );
  web.Worker? worker;
  try {
    final result = Completer<List<int>>();
    worker = web.Worker(url.toJS);
    worker.addEventListener(
      'message',
      ((web.MessageEvent event) {
        if (result.isCompleted) return;
        final data = event.data.dartify() as Map;
        if (data['error'] case final String error) {
          result.completeError(FormatException(error, pattern));
        } else {
          result.complete(
            (data['matches'] as List)
                .cast<num>()
                .map((i) => i.toInt())
                .toList(),
          );
        }
      }).toJS,
    );
    void failed(web.Event event) {
      if (!result.isCompleted) {
        result.completeError(
          StateError('regular expression worker unavailable'),
        );
      }
    }

    worker.addEventListener('error', failed.toJS);
    worker.addEventListener('messageerror', failed.toJS);
    worker.postMessage({'pattern': pattern, 'texts': texts}.jsify());
    return await result.future.timeout(
      const Duration(seconds: 2),
      onTimeout: () {
        throw StateError('regular expression search exceeded its time limit');
      },
    );
  } finally {
    worker?.terminate();
    web.URL.revokeObjectURL(url);
  }
}
