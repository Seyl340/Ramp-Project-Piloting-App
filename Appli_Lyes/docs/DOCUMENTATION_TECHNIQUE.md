# Documentation Technique - Application de contrôle de rampe Boccia

## Technologies utilisées

### Application Mobile
- **Langage** : Dart
- **Framework** : Flutter 3.x
- **Architecture** : Clean Architecture
- **Gestion d'état** : StatefulWidget
- **Communication Bluetooth** : flutter_blue_plus

### Microcontrôleur
- **Matériel** : Raspberry Pi Pico W
- **Langage** : MicroPython
- **Communication** : Bluetooth Low Energy (BLE)

## Structure du projet

```
lib/
├── constants/
│   ├── app_colors.dart      # Définition des couleurs
├── screens/
│   ├── splash_screen.dart   # Écran de démarrage
│   ├── login_screen.dart    # Écran de connexion Bluetooth
│   └── control_screen.dart  # Écran de contrôle principal
├── services/
│   └── bluetooth_service.dart # Gestion de la communication Bluetooth
├── widgets/
│   └── common/
│       └── gradient_background.dart # Fond dégradé commun
└── main.dart               # Point d'entrée de l'application
```

## Protocole de communication

### Format des commandes
- Contrôle vertical : `VERTICAL:angle`
  - Exemple : `VERTICAL:45`
  - Plage : 0 à 90 degrés

- Contrôle horizontal : `HORIZONTAL:angle`
  - Exemple : `HORIZONTAL:-30`
  - Plage : -45 à 45 degrés

### Caractéristiques Bluetooth
- Service UUID : [À définir selon votre configuration]
- Caractéristique de contrôle UUID : [À définir selon votre configuration]

## Installation et déploiement

### Prérequis
- Flutter SDK
- Android Studio ou VS Code
- Android SDK (pour Android)
- Xcode (pour iOS)
- Python 3.x (pour le Pico W)

### Configuration du projet
1. Cloner le repository
2. Exécuter `flutter pub get`
3. Configurer les UUIDs Bluetooth dans `bluetooth_service.dart`
4. Compiler et déployer

## Tests
- Tests unitaires pour la logique de contrôle
- Tests d'intégration pour la communication Bluetooth
- Tests de widget pour l'interface utilisateur 