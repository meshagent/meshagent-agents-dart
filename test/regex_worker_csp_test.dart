@TestOn('browser')
library;

import 'package:meshagent_agents/src/regex_search.dart';
import 'package:test/test.dart';
import 'package:web/web.dart' as web;

void main() {
  test(
    'blocked browser workers fail closed without synchronous fallback',
    () async {
      // This test's iframe has its own policy. Once installed, the restriction
      // persists for this document even if the meta element is removed.
      final meta = web.HTMLMetaElement()
        ..httpEquiv = 'Content-Security-Policy'
        ..content = "worker-src 'none'";
      web.document.head!.appendChild(meta);
      await expectLater(
        regexMatchingIndices('safe', ['safe']),
        throwsA(anything),
      );
    },
  );
}
