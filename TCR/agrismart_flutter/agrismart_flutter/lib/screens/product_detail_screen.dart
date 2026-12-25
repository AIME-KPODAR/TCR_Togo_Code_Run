import 'package:flutter/material.dart';

import '../models.dart';
import '../theme.dart';
import '../widgets.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(product.name)),
        body: PageBody(children: [
          const DemoNotice(
              "Fiche non validée par un agronome. Suivez l'étiquette du produit et demandez conseil avant tout traitement."),
          Text('${product.emoji}  ${product.type}', style: const TextStyle(fontSize: 18)),
          const SectionLabel('Dosage indiqué'),
          Text(product.dosage, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
          Text('📅 Période : ${product.period}'),
          const SectionLabel("Mode d'emploi"),
          Text(product.usage, style: const TextStyle(height: 1.5)),
          const SectionLabel('Équipements de protection'),
          Wrap(spacing: 8, runSpacing: 8, children: [for (final e in product.protection) Chip(label: Text('🛡️ $e'))]),
          const SectionLabel('⚠️ Risques en cas de mauvaise utilisation'),
          for (final r in product.risks) _RiskCard(r),
        ]),
      );
}

class _RiskCard extends StatelessWidget {
  const _RiskCard(this.risk);
  final Risk risk;

  @override
  Widget build(BuildContext context) {
    final color = switch (risk.kind) {
      RiskKind.danger => AppColors.danger,
      RiskKind.warn => AppColors.ochre,
      RiskKind.eco => AppColors.success,
    };
    return Card(
      color: color.withValues(alpha: 0.08),
      child: ListTile(
        leading: Text(risk.icon, style: const TextStyle(fontSize: 22)),
        title: Text(risk.title, style: TextStyle(fontWeight: FontWeight.w700, color: color)),
        subtitle: Text(risk.description),
      ),
    );
  }
}
