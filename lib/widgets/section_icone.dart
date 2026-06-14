import 'package:flutter/material.dart';

class SectionIcone extends StatelessWidget {
  const SectionIcone({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _ContactAction(icon: Icons.phone, label: 'Téléphone'),
        _ContactAction(icon: Icons.email, label: 'Mail'),
        _ContactAction(icon: Icons.share, label: 'Partage'),
      ],
    );
  }
}

class _ContactAction extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ContactAction({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 26,
          child: Icon(icon),
        ),
        const SizedBox(height: 8),
        Text(label),
      ],
    );
  }
}
