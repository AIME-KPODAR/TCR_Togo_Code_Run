import 'package:flutter/material.dart';

import '../data/demo_data.dart';
import '../models.dart';
import '../widgets.dart';

class CropsScreen extends StatelessWidget {
  const CropsScreen({super.key});

  @override
  Widget build(BuildContext context) => PageBody(children: [
        const SectionLabel('Guide des cultures du Togo'),
        for (final c in crops)
          EmojiTile(
            emoji: c.emoji,
            title: c.name,
            subtitle: '📍 ${c.region} · ⏱ ${c.duration}',
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context)
                .push(MaterialPageRoute<void>(builder: (_) => CropDetailScreen(crop: c))),
          ),
      ]);
}

class CropDetailScreen extends StatelessWidget {
  const CropDetailScreen({super.key, required this.crop});
  final Crop crop;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text('${crop.emoji} ${crop.name}')),
        body: PageBody(children: [
          const DemoNotice('Valeurs indicatives, à valider par un agronome.'),
          Text('📍 ${crop.region}'),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: [
            Chip(label: Text('Rendement : ${crop.yieldRange}')),
            Chip(label: Text('Eau : ${crop.water}')),
            Chip(label: Text('Température : ${crop.temperature}')),
          ]),
          const SectionLabel('Calendrier cultural'),
          for (final s in crop.stages)
            Card(
              color: Colors.white,
              child: ListTile(
                leading: Icon(Icons.circle, size: 14, color: s.color),
                title: Text(s.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text('${s.description}\n⏱ ${s.period}'),
              ),
            ),
        ]),
      );
}
