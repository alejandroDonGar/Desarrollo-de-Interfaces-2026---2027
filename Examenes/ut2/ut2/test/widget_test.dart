// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:examen_ut2/pregunta4.dart';

void main() {
  //* TEST 1:
  testWidgets('Comprueba que el aforo empieza en "0"', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: ContadorAforo())),
    );
    expect(find.text('0'), findsOne);
  });

  //* TEST 2:
  testWidgets('Comprueba que el boton "+" añade 1 elemento', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: ContadorAforo())),
    );
    await tester.tap(find.text('+'));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
  });

  //* TEST 3:
  testWidgets('Comprueba que el boton "-" elimine 1 elemento', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: ContadorAforo())),
    );
    await tester.tap(find.text('-'));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);
  });

  //* TEST 4:
  testWidgets('Comprueba que con "0" personas, el boton de "-" está desactivado', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: ContadorAforo())),
    );
    await tester.pump();
    expect(find.text('-'), isNull);
  });

  //* TEST 5:
  testWidgets('Comprueba que el boton "-" elimine 1 elemento', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: ContadorAforo())),
    );
    await tester.tap(find.text('Desalojar'));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);
  });
}