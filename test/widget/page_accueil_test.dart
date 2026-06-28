import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qualite_mobile_s5/main.dart';

void main() {
  group('PageAccueil - tests de widgets', () {
    testWidgets('affiche le titre "Liste des étudiants"', (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());

      expect(find.text('Liste des étudiants'), findsOneWidget);
    });

    testWidgets('affiche la liste des noms attendus', (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());

      expect(find.text('Nom: Alice'), findsOneWidget);
      expect(find.text('Nom: Bob'), findsOneWidget);
      expect(find.text('Nom: Charlie'), findsOneWidget);
      expect(find.text('Nom: David'), findsOneWidget);
      expect(find.text('Nom: Eve'), findsOneWidget);
    });

    testWidgets('affiche le bouton "Calculer la moyenne de la classe"', (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());

      expect(find.widgetWithText(ElevatedButton, 'Calculer la moyenne de la classe'), findsOneWidget);
    });

    testWidgets('un appui sur le bouton affiche la boîte de dialogue avec la moyenne', (WidgetTester tester) async {
      await tester.pumpWidget(const MonApplication());

      // Aucune boîte de dialogue ne doit être visible avant le clic
      expect(find.byType(AlertDialog), findsNothing);

      await tester.tap(find.widgetWithText(ElevatedButton, 'Calculer la moyenne de la classe'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('Moyenne des étudiants'), findsOneWidget);
      // (17.25 + 16.5 + 11.75 + 12.75 + 13.5) / 5 = 14.35
      expect(find.text('La moyenne des étudiants est : 14.35'), findsOneWidget);

      // Le bouton OK doit permettre de fermer la boîte de dialogue
      await tester.tap(find.widgetWithText(TextButton, 'OK'));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsNothing);
    });
  });
}
