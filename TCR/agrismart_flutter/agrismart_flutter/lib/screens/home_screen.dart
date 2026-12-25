import 'package:flutter/material.dart';

import '../l10n.dart';
import '../theme.dart';
import '../widgets.dart';
import 'weather_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.language, required this.onOpenTab});
  final AppLanguage language;
  final ValueChanged<int> onOpenTab;

  void _openWeather(BuildContext context) =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const WeatherScreen()));

  @override
  Widget build(BuildContext context) {
    String t(String key) => tr(language, key);
    return PageBody(children: [
      const DemoNotice('Version de démonstration : météo, alerte et calendrier sont des exemples.'),
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: AppColors.earth, borderRadius: BorderRadius.circular(12)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(t('hello'), style: const TextStyle(color: Colors.white70)),
          Text(t('welcome'),
              style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          const Text('⛅ 28°C · Partiellement nuageux · Lomé · Humidité 72%',
              style: TextStyle(color: Colors.white)),
          const SizedBox(height: 8),
          Text('⚠️ ${t('alert_rain')}', style: const TextStyle(color: Color(0xFFFCD34D), fontSize: 12)),
        ]),
      ),
      const SizedBox(height: 12),
      _QuickAction(emoji: '📷', title: t('q_scan'), subtitle: t('q_scan_d'), onTap: () => onOpenTab(1)),
      _QuickAction(emoji: '🔬', title: t('q_disease'), subtitle: t('q_disease_d'), onTap: () => onOpenTab(2)),
      _QuickAction(emoji: '🌦️', title: t('q_meteo'), subtitle: t('q_meteo_d'), onTap: () => _openWeather(context)),
      _QuickAction(emoji: '📊', title: t('q_market'), subtitle: t('q_market_d'), onTap: () => onOpenTab(4)),
      SectionLabel(t('cal_title')),
      const EmojiTile(emoji: '🌽', title: 'Maïs', subtitle: 'Épandage engrais NPK', trailing: Text('5 juil.')),
      const EmojiTile(emoji: '🥔', title: 'Manioc', subtitle: 'Contrôle des maladies', trailing: Text('12 juil.')),
      const EmojiTile(emoji: '🍠', title: 'Igname', subtitle: 'Début de récolte', trailing: Text('20 juil.')),
    ]);
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({required this.emoji, required this.title, required this.subtitle, required this.onTap});
  final String emoji, title, subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => EmojiTile(
        emoji: emoji,
        title: title,
        subtitle: subtitle,
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      );
}
