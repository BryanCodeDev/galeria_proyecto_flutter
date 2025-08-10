import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:galeria_proyecto/main.dart';

void main() {
  testWidgets('Menu principal test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp());

    // Verify that our menu appears
    expect(find.text('Selecciona una versión de la Galería'), findsOneWidget);
    expect(find.text('Galería V0'), findsOneWidget);
    expect(find.text('Galería V1'), findsOneWidget);
    expect(find.text('Galería V2'), findsOneWidget);
  });
}