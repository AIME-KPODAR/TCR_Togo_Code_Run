import 'package:flutter/material.dart';

import '../data/demo_data.dart';
import '../theme.dart';
import '../widgets.dart';

/// 15000 -> « 15 000 ».
String formatFcfa(int value) =>
    value.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ' ');

class MarketScreen extends StatelessWidget {
  const MarketScreen({super.key});

  @override
  Widget build(BuildContext context) => PageBody(children: [
        const DemoNotice("Prix d'exemple : ne vous en servez pas pour vendre ou acheter."),
        const SectionLabel('Marché de Lomé'),
        for (final m in marketPrices)
          EmojiTile(
            emoji: m.emoji,
            title: m.name,
            subtitle: 'Par ${m.unit}',
            trailing: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text('${formatFcfa(m.price)} FCFA', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
              Text('${m.trend > 0 ? '↑' : '↓'} ${m.trend.abs()}%',
                  style: TextStyle(color: m.trend > 0 ? AppColors.success : AppColors.danger)),
            ]),
          ),
      ]);
}
