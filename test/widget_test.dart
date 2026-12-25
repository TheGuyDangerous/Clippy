import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cdcfuckerrr/firebase_options.dart';
import 'package:cdcfuckerrr/main.dart';

void main() {
  testWidgets('ValueListenableBuilder2 rebuilds when either value changes',
      (WidgetTester tester) async {
    final first = ValueNotifier('a');
    final second = ValueNotifier(1);
    await tester.pumpWidget(MaterialApp(
      home: ValueListenableBuilder2<String, int>(
        first: first,
        second: second,
        builder: (context, a, b, child) => Text('$a$b'),
      ),
    ));
    expect(find.text('a1'), findsOneWidget);

    first.value = 'b';
    await tester.pump();
    expect(find.text('b1'), findsOneWidget);

    second.value = 2;
    await tester.pump();
    expect(find.text('b2'), findsOneWidget);
  });

  test('Firebase options are read from .env', () {
    dotenv.testLoad(fileInput: '''
FIREBASE_API_KEY=key
FIREBASE_APP_ID=app
FIREBASE_MESSAGING_SENDER_ID=sender
FIREBASE_PROJECT_ID=project
FIREBASE_AUTH_DOMAIN=example.com
FIREBASE_DATABASE_URL=https://example.com
FIREBASE_STORAGE_BUCKET=bucket
''');

    final options = DefaultFirebaseOptions.web;
    expect(options.apiKey, 'key');
    expect(options.projectId, 'project');
    expect(options.databaseURL, 'https://example.com');
  });
}
