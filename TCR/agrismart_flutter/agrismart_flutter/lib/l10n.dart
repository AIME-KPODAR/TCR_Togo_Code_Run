/// Traductions de l'accueil. Une clé absente retombe sur le français.
///
/// - Ewé : repris de design_2, À FAIRE RELIRE par un locuteur natif.
/// - Kabiyè : à traduire (les textes « KAB » de design_2 étaient du kabyle).
enum AppLanguage {
  fr('FR', 'Français'),
  ee('EWÉ', 'Éwé');

  const AppLanguage(this.short, this.label);
  final String short, label;
}

const _fr = <String, String>{
  'hello': 'Bonjour, agriculteur',
  'welcome': 'Cultivez plus intelligent chaque jour',
  'alert_rain': "Fortes pluies prévues dans 48h — Reportez l'épandage d'engrais pour éviter le lessivage.",
  'q_scan': 'Scanner étiquette',
  'q_scan_d': 'Identifier un produit en quelques secondes',
  'q_disease': 'Diagnostiquer',
  'q_disease_d': 'Photographiez une feuille malade',
  'q_meteo': 'Météo agricole',
  'q_meteo_d': 'Alertes et conseils personnalisés',
  'q_market': 'Cours du marché',
  'q_market_d': 'Prix des marchés locaux',
  'cal_title': 'Calendrier agricole — Juillet',
};

const _ee = <String, String>{
  'hello': 'Woezon, dusimenya ŋutsu',
  'alert_rain': 'Tsidzidzi ga le xɔme eve me — Ɖeka agble nututi na ame wò le ŋu o.',
  'q_scan': 'Scan kakla',
  'q_scan_d': 'Tia agble ŋuti ɖevi sesie o',
  'q_disease': 'Agble dɔwɔna',
  'q_disease_d': 'Dze foto le fo le nyateƒe',
  'q_meteo': 'Dzɔdzɔe ŋkume',
  'q_meteo_d': 'Sesie kple susu',
  'q_market': 'Xɔ ŋkume',
  'q_market_d': 'Dzedze ŋkume le ago me',
  'cal_title': 'Agble calendar — Siamlɔm',
};

String tr(AppLanguage language, String key) =>
    (language == AppLanguage.ee ? _ee[key] : null) ?? _fr[key] ?? key;
