import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/redacteur.dart';

class RedacteurController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<QuerySnapshot> get redacteursStream =>
      _firestore.collection('redacteurs').snapshots();

  Future<void> ajouterRedacteur(String nom, String specialite) async {
    final redacteur = Redacteur(
      id: '',
      nom: nom.trim(),
      specialite: specialite.trim(),
    );

    await _firestore.collection('redacteurs').add(redacteur.toMap());
  }

  Future<void> modifierRedacteur(
    String id,
    String nom,
    String specialite,
  ) async {
    final redacteur = Redacteur(
      id: id,
      nom: nom.trim(),
      specialite: specialite.trim(),
    );

    await _firestore.collection('redacteurs').doc(id).update(redacteur.toMap());
  }

  Future<void> supprimerRedacteur(String id) async {
    await _firestore.collection('redacteurs').doc(id).delete();
  }
}
