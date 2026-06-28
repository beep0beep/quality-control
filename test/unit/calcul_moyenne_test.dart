import 'package:flutter_test/flutter_test.dart';
import 'package:qualite_mobile_s5/calcul_moyenne.dart';
import 'package:qualite_mobile_s5/etudiant.dart';

void main() {
  group('calculerMoyenne', () {
    test('cas simple : deux étudiants (10.0 et 14.0) -> moyenne 12.0', () {
      final etudiants = [
        Etudiant(nom: 'Test1', moyenne: 10.0),
        Etudiant(nom: 'Test2', moyenne: 14.0),
      ];

      final resultat = calculerMoyenne(etudiants);

      expect(resultat, 12.0);
    });

    test('cas varié : cinq étudiants -> moyenne correcte', () {
      final etudiants = [
        Etudiant(nom: 'Alice', moyenne: 17.25),
        Etudiant(nom: 'Bob', moyenne: 16.5),
        Etudiant(nom: 'Charlie', moyenne: 11.75),
        Etudiant(nom: 'David', moyenne: 12.75),
        Etudiant(nom: 'Eve', moyenne: 13.5),
      ];

      final resultat = calculerMoyenne(etudiants);

      // (17.25 + 16.5 + 11.75 + 12.75 + 13.5) / 5 = 71.75 / 5 = 14.35
      expect(resultat, closeTo(14.35, 0.0001));
    });

    test('liste vide -> moyenne de 0.0 (pas d\'exception)', () {
      final resultat = calculerMoyenne(<Etudiant>[]);

      expect(resultat, 0.0);
    });

    test('un seul étudiant -> moyenne égale à sa propre note', () {
      final etudiants = [Etudiant(nom: 'Solo', moyenne: 15.0)];

      final resultat = calculerMoyenne(etudiants);

      expect(resultat, 15.0);
    });

    test('le résultat conserve les décimales (type double)', () {
      final etudiants = [
        Etudiant(nom: 'A', moyenne: 10.0),
        Etudiant(nom: 'B', moyenne: 11.0),
        Etudiant(nom: 'C', moyenne: 12.0),
      ];

      final resultat = calculerMoyenne(etudiants);

      // 33 / 3 = 11.0 exactement, mais le type doit rester double
      expect(resultat, isA<double>());
      expect(resultat, 11.0);
    });
  });
}
