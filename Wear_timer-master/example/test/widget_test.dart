import 'package:flutter_test/flutter_test.dart';
import 'package:wear_timer/wear_timer.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('CircularTimerWidget initializes with full progress', (
    WidgetTester tester,
  ) async {
    const totalDuration = Duration(minutes: 1);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CircularTimerWidget(
            duration: totalDuration,
            showTimeText: true,
          ),
        ),
      ),
    );

    // Verifica se o texto inicial está correto (01:00)
    expect(find.text('01:00'), findsOneWidget);
  });

  testWidgets('CircularTimerWidget toggles text between Iniciar and Pausar', (
    WidgetTester tester,
  ) async {
    const totalDuration = Duration(seconds: 5);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CircularTimerWidget(
            duration: totalDuration,
            showTimeText: true,
          ),
        ),
      ),
    );

    // Inicialmente deve mostrar "Iniciar"
    expect(find.text('Iniciar'), findsOneWidget);

    // Toque para iniciar
    await tester.tap(find.byType(CircularTimerWidget));
    await tester.pump();

    // Agora deve mostrar "Pausar"
    expect(find.text('Pausar'), findsOneWidget);
  });
}
