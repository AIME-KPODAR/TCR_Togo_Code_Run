import 'package:flutter/material.dart';

import '../data/demo_data.dart';
import '../widgets.dart';
import 'product_detail_screen.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final query = _query.trim().toLowerCase();
    final results = products
        .where((p) => p.name.toLowerCase().contains(query) || p.type.toLowerCase().contains(query))
        .toList();
    return PageBody(children: [
      const DemoNotice("Le scan par caméra n'est pas encore disponible. Cherchez le produit par son nom."),
      TextField(
        decoration: const InputDecoration(
          prefixIcon: Icon(Icons.search),
          hintText: 'Rechercher un produit...',
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(),
        ),
        onChanged: (value) => setState(() => _query = value),
      ),
      SectionLabel(query.isEmpty ? 'Catalogue' : 'Résultats de recherche'),
      if (results.isEmpty) const Text('Aucun produit trouvé.'),
      for (final p in results)
        EmojiTile(
          emoji: p.emoji,
          title: p.name,
          subtitle: '${p.type} · ${p.category}',
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.of(context)
              .push(MaterialPageRoute<void>(builder: (_) => ProductDetailScreen(product: p))),
        ),
    ]);
  }
}
