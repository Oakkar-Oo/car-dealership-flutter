import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'login_screen.dart';



void main(){
  testWidgets("Login screen displays correctly", (WidgetTester tester) async{
    final emailField = find.byKey(Key('emailField'));
    final passwordField = find.byKey(Key('passwordField'));
    final loginButton = find.byKey(Key('loginButton'));

    await tester.pumpWidget(MaterialApp(home: LoginScreen()));
    await tester.enterText(emailField, "test@example.com");
    await tester.enterText(passwordField, "123456");
    await tester.tap(loginButton);
    await tester.pump();
    expect(find.text("test@example.com"), findsOneWidget);
    expect(find.text("123456"), findsOneWidget);

  } );
  
}

