import 'dart:async';

import 'package:meshagent_agents/src/regex_search.dart';
import 'package:test/test.dart';

void main() {
  test('preserves native and browser RegExp matching features', () async {
    const texts = ['two target', 'targetx', 'foo foo', '123-123', 'no match'];
    for (final pattern in [
      r'(?<=two )target',
      r'target(?!x)',
      r'(\w+) \1',
      r'(\d+)-(\1)',
    ]) {
      final regex = RegExp(pattern);
      expect(await regexMatchingIndices(pattern, texts), [
        for (var i = 0; i < texts.length; i++)
          if (regex.hasMatch(texts[i])) i,
      ]);
    }
    expect(await regexMatchingIndices('target', const []), isEmpty);
    expect(await regexMatchingIndices(r'^$', const ['', 'a']), [0]);
  });

  test('invalid patterns fail and the next search works', () async {
    await expectLater(
      regexMatchingIndices('[', ['hello']),
      throwsFormatException,
    );
    expect(await regexMatchingIndices('hello', ['hello']), [0]);
  });

  test('rejects oversized patterns, text and item counts before workers', () {
    expect(() => regexMatchingIndices('a' * 4097, []), throwsArgumentError);
    expect(() => regexMatchingIndices('é' * 2049, []), throwsArgumentError);
    expect(
      () => regexMatchingIndices('a', ['a' * (8 * 1024 * 1024 + 1)]),
      throwsArgumentError,
    );
    expect(
      () => regexMatchingIndices('a', List.filled(100001, '')),
      throwsArgumentError,
    );
    expect(
      () => regexMatchingIndices('a', List.filled(9, 'a' * (1024 * 1024))),
      throwsArgumentError,
    );
  });

  test(
    'pathological match times out without blocking the event loop',
    () async {
      var ticks = 0;
      final timer = Timer.periodic(
        const Duration(milliseconds: 20),
        (_) => ticks++,
      );
      final watch = Stopwatch()..start();
      try {
        await expectLater(
          regexMatchingIndices(r'(a+)+$', ['${'a' * 128}!']),
          throwsA(
            isA<StateError>().having(
              (e) => e.message,
              'message',
              contains('time limit'),
            ),
          ),
        );
        expect(ticks, greaterThan(10));
        expect(watch.elapsed, lessThan(const Duration(seconds: 5)));
        expect(await regexMatchingIndices('ready', ['ready']), [0]);
      } finally {
        timer.cancel();
      }
    },
    timeout: const Timeout(Duration(seconds: 10)),
  );
}
