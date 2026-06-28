import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:qualite_mobile_s5/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Scénario d\'intégration complet', () {
    testWidgets(
      'cliquer sur un étudiant ouvre la page de détails avec ses informations',
      (WidgetTester tester) async {
        await tester.pumpWidget(const MonApplication());
        await tester.pumpAndSettle();

        // Étape 1 : on est bien sur la page d'accueil
        expect(find.text('Liste des étudiants'), findsOneWidget);
        expect(find.text('Nom: Alice'), findsOneWidget);

        // Étape 2 : on appuie sur l'étudiant "Alice"
        await tester.tap(find.text('Nom: Alice'));
        await tester.pumpAndSettle();

        // Étape 3 : la page de détails s'ouvre et affiche le bon étudiant
        expect(find.text('Détails de l\'étudiant'), findsOneWidget);
        expect(find.text('Nom de l\'étudiant : Alice'), findsOneWidget);
        expect(find.text('Moyenne : 17.25'), findsOneWidget);

        // Étape 4 : on revient à la page précédente
        await tester.pageBack();
        await tester.pumpAndSettle();

        expect(find.text('Liste des étudiants'), findsOneWidget);

        // Étape 5 : on teste aussi le bouton de calcul de moyenne
        await tester.tap(find.widgetWithText(ElevatedButton, 'Calculer la moyenne de la classe'));
        await tester.pumpAndSettle();

        expect(find.byType(AlertDialog), findsOneWidget);
        expect(find.text('La moyenne des étudiants est : 14.35'), findsOneWidget);
      },
    );
  });
}
