import 'package:activite_firebase/models/redacteur.dart';
import 'package:activite_firebase/widgets/section_titre.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Redacteur.toMap convertit le modele pour Firestore', () {
    final redacteur = Redacteur(
      id: 'abc',
      nom: 'Amina Diallo',
      specialite: 'Culture',
    );

    expect(redacteur.toMap(), {
      'nom': 'Amina Diallo',
      'specialite': 'Culture',
    });
  });

  testWidgets('SectionTitre affiche le nom du magazine', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SectionTitre(),
        ),
      ),
    );

    expect(find.text('Magazine Infos'), findsOneWidget);
    expect(find.text('Actualites, culture, technologie et societe'), findsOneWidget);
  });
}
