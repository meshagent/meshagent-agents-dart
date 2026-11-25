import 'dart:async';
import 'dart:isolate';

void _search((String, List<String>, SendPort) input) {
  final (pattern, texts, reply) = input;
  try {
    final regex = RegExp(pattern);
    reply.send([
      for (var i = 0; i < texts.length; i++)
        if (regex.hasMatch(texts[i])) i,
    ]);
  } on FormatException catch (error) {
    reply.send(error);
  }
}

Future<List<int>> searchBatch(String pattern, List<String> texts) async {
  final replies = ReceivePort();
  final result = Completer<List<int>>();
  final exited = Completer<void>();
  final messages = replies.listen((dynamic value) {
    if (value == null && !exited.isCompleted) exited.complete();
    if (result.isCompleted) return;
    if (value is List<int>) {
      result.complete(value);
    } else {
      result.completeError(
        value is FormatException
            ? value
            : StateError('regular expression worker failed'),
      );
    }
  });
  Isolate? isolate;
  // Start the deadline before spawn; if spawn completes after timeout, its
  // completion handler still terminates the late worker.
  var closed = false;
  final spawn =
      Isolate.spawn(
        _search,
        (pattern, texts, replies.sendPort),
        onError: replies.sendPort,
        onExit: replies.sendPort,
      ).then((value) {
        isolate = value;
        if (closed) value.kill(priority: Isolate.immediate);
      });
  try {
    return await (() async {
      await spawn;
      return await result.future;
    })().timeout(
      const Duration(seconds: 2),
      onTimeout: () {
        throw StateError('regular expression search exceeded its time limit');
      },
    );
  } finally {
    closed = true;
    isolate?.kill(priority: Isolate.immediate);
    try {
      if (isolate != null) {
        await exited.future.timeout(const Duration(seconds: 1));
      }
    } finally {
      await messages.cancel();
      replies.close();
    }
  }
}
