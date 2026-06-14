import 'package:flutter/material.dart';

import '../controllers/redacteur_controller.dart';
import '../widgets/section_icone.dart';
import '../widgets/section_service.dart';
import '../widgets/section_texte.dart';
import '../widgets/section_titre.dart';
import 'ajout_redacteur_page.dart';
import 'redacteur_info_page.dart';

class PageAccueil extends StatelessWidget {
  PageAccueil({super.key});

  final RedacteurController controller = RedacteurController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Magazine Infos',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person_add),
              title: const Text('Ajouter un rédacteur'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AjoutRedacteurPage(controller: controller),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('Informations des rédacteurs'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RedacteurInfoPage(controller: controller),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _CouvertureMagazine(),
            const SizedBox(height: 24),
            const SectionTitre(),
            const SizedBox(height: 16),
            const SectionTexte(),
            const SizedBox(height: 24),
            const SectionIcone(),
            const SizedBox(height: 28),
            const SectionService(),
            const SizedBox(height: 28),
            FilledButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RedacteurInfoPage(controller: controller),
                  ),
                );
              },
              icon: const Icon(Icons.people_alt),
              label: const Text('Voir les rédacteurs'),
            ),
          ],
        ),
      ),
    );
  }
}

class _CouvertureMagazine extends StatelessWidget {
  const _CouvertureMagazine();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blue.shade700,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Stack(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Icon(Icons.article, size: 56, color: Colors.white),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Text(
              'Votre magazine numérique\navec gestion des redacteurs',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                height: 1.25,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
