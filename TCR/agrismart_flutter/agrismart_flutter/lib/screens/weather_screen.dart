import 'package:flutter/material.dart';

import '../widgets.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  static const _forecast = [
    ('Auj.', '⛅', 28),
    ('Lun.', '🌧️', 26),
    ('Mar.', '⛈️', 24),
    ('Mer.', '🌤️', 29),
    ('Jeu.', '☀️', 31),
    ('Ven.', '🌤️', 30),
    ('Sam.', '☀️', 32),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Météo agricole')),
        body: PageBody(children: [
          const DemoNotice("Météo d'exemple : elle ne reflète pas le temps réel."),
          const EmojiTile(
              emoji: '⛅',
              title: '28° · Partiellement nuageux',
              subtitle: 'Lomé · Ressenti 31° · Pluie 65% · Humidité 72% · Vent 12 km/h · 1012 hPa'),
          const SectionLabel('Prévisions'),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: [
              for (final (day, icon, temp) in _forecast)
                Card(
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(children: [Text(day), Text(icon, style: const TextStyle(fontSize: 24)), Text('$temp°')]),
                  ),
                ),
            ]),
          ),
          const SectionLabel('Alertes agricoles'),
          const EmojiTile(
              emoji: '🌧️',
              title: 'Fortes pluies dans 48h',
              subtitle: "Reportez l'épandage d'engrais et de pesticides. Risque de lessivage élevé. Profitez-en pour sarcler."),
          const EmojiTile(
              emoji: '☀️',
              title: 'Bonne fenêtre jeudi–vendredi',
              subtitle: "Conditions idéales pour le semis du maïs et l'application de traitements foliaires."),
          const EmojiTile(
              emoji: '💧',
              title: 'Humidité favorable',
              subtitle: "L'humidité à 72% est idéale pour la germination. Période optimale pour les nouvelles plantations."),
        ]),
      );
}
