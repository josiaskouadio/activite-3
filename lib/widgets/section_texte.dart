import 'package:flutter/material.dart';

class SectionTexte extends StatelessWidget {
  const SectionTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      "Magazine Infos est une application mobile dédiée à la gestion et à la consultation des informations d'un magazine numérique. "
      "Ce module permet de gérer les rédacteurs avec Firebase Firestore et une architecture MVC claire.",
      textAlign: TextAlign.justify,
      style: TextStyle(fontSize: 16, height: 1.5),
    );
  }
}
