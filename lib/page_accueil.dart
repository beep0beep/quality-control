import 'package:flutter/material.dart';
import 'etudiant.dart';
import 'calcul_moyenne.dart';

/// Page d'accueil affichant la liste des étudiants et un bouton permettant
/// de calculer puis afficher la moyenne de la classe.
class PageAccueil extends StatelessWidget {
  PageAccueil({super.key});

  final List<Etudiant> etudiants = [
    Etudiant(nom: 'Alice', moyenne: 17.25),
    Etudiant(nom: 'Bob', moyenne: 16.5),
    Etudiant(nom: 'Charlie', moyenne: 11.75),
    Etudiant(nom: 'David', moyenne: 12.75),
    Etudiant(nom: 'Eve', moyenne: 13.5),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Liste des étudiants')),
      // Correction : Padding n'accepte qu'un seul enfant (`child`) et ne
      // peut pas recevoir directement les propriétés mainAxisAlignment,
      // crossAxisAlignment et children, qui appartiennent à un widget de
      // type Flex (Column/Row). Un Column est donc inséré entre le
      // Padding et la liste de widgets.
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Text(
              'Liste des étudiants et de leurs moyennes :',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16.0),
            Expanded(
              child: ListView.builder(
                itemCount: etudiants.length,
                itemBuilder: (context, index) {
                  final etudiant = etudiants[index];
                  // Correction : le ListTile a besoin de peindre ses effets
                  // d'encre (ink splash) sur le Material ancestor le plus
                  // proche. Comme le Container ci-dessous a une decoration
                  // (couleur de fond), il crée une DecoratedBox qui se place
                  // entre le ListTile et ce Material, masquant ainsi les
                  // effets visuels au clic (avertissement Flutter :
                  // "ListTile background color or ink splashes may be
                  // invisible"). La solution consiste à fournir un Material
                  // propre au ListTile, à l'intérieur du Container : le
                  // ClipRRect garde les coins arrondis du fond gris, et le
                  // Material (de couleur transparente) accueille les effets
                  // d'encre du ListTile sans masquer le fond.
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16.0),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10.0),
                      child: Material(
                        color: Colors.transparent,
                        child: ListTile(
                          title: Text('Nom: ${etudiant.nom}'),
                          subtitle: Text('Moyenne : ${etudiant.moyenne}'),
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              '/details',
                              arguments: etudiant,
                            );
                          },
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(
              // Correction : remplacement du guillemet typographique
              // incorrect (’) par une apostrophe d'échappement standard.
              child: const Text('Calculer la moyenne de la classe'),
              onPressed: () {
                final average = calculerMoyenne(etudiants);
                moyenneAlertDialog(context, average);
              },
            ),
          ],
        ),
      ),
    );
  }

  void moyenneAlertDialog(BuildContext context, double average) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Moyenne des étudiants'),
          content: Text(
            'La moyenne des étudiants est : ${average.toStringAsFixed(2)}',
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}
