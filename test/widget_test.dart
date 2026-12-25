import 'package:bcrypt/bcrypt.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:login_hash_register/main.dart';

void main() {
  testWidgets('register mode asks for the password twice', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(TextField), findsNWidgets(2));

    await tester.tap(find.byType(InkWell).last);
    await tester.pump();

    expect(find.byType(TextField), findsNWidgets(3));
  });

  test('a stored hash only accepts its own password', () {
    final hash = BCrypt.hashpw('test-password', BCrypt.gensalt(logRounds: 4));

    expect(BCrypt.checkpw('test-password', hash), isTrue);
    expect(BCrypt.checkpw('other', hash), isFalse);
  });
}
