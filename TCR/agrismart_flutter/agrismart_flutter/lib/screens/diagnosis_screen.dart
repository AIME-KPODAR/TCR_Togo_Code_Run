import 'package:flutter/material.dart';

import '../data/demo_data.dart';
import '../models.dart';
import '../widgets.dart';

class DiagnosisScreen extends StatelessWidget {
  const DiagnosisScreen({super.key});

  @override
  Widget build(BuildContext context) => PageBody(children: [
        const DemoNotice(
            "Le diagnostic par photo n'est pas encore disponible. Consultez les fiches des maladies fréquentes."),
        const SectionLabel('Maladies fréquentes au Togo'),
        for (final d in diseases)
          EmojiTile(
            emoji: d.emoji,
            title: d.name,
            subtitle: d.crop,
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context)
                .push(MaterialPageRoute<void>(builder: (_) => DiseaseDetailScreen(disease: d))),
          ),
      ]);
}

class DiseaseDetailScreen extends StatelessWidget {
  const DiseaseDetailScreen({super.key, required this.disease});
  final Disease disease;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(disease.name)),
        body: PageBody(children: [
          const DemoNotice('Conseils non validés par un agronome.'),
          Text('${disease.emoji}  ${disease.crop}', style: const TextStyle(fontSize: 18)),
          Text(disease.latinName, style: const TextStyle(fontStyle: FontStyle.italic)),
          const SectionLabel('Remèdes proposés'),
          for (final (index, remedy) in disease.remedies.indexed)
            Card(
              color: Colors.white,
              child: ListTile(leading: CircleAvatar(child: Text('${index + 1}')), title: Text(remedy)),
            ),
        ]),
      );
}
