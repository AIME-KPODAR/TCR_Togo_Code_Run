# AgriSmart (Flutter)

Réécriture de `AgriSmart_design_2` pour Android, iOS et le web.

## Lancer

```bash
flutter create . --org tg.agrismart --platforms=android,ios,web
flutter pub get
flutter analyze
flutter test
flutter run -d chrome     # web
flutter run               # téléphone branché
```

`flutter create` ajoute les dossiers des plateformes sans remplacer `lib/`.
La version iOS se compile sur un Mac.

## État : démonstration

| Fonction | État |
|---|---|
| Météo, alertes, calendrier, prix | Données d'exemple |
| Scan d'étiquette | Recherche par nom seulement |
| Diagnostic par photo | Fiches maladies seulement |
| Audio et vidéo | Non repris (simulés dans design_2) |
| Éwé | Accueil seulement, à faire relire |
| Kabiyè | À traduire |

Les dosages et conseils de `lib/data/demo_data.dart` doivent être validés par un
agronome, avec l'homologation des produits au Togo, avant tout usage réel.
