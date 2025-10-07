# Changer le logo de l'application

## 1. Préparer le logo
- Créez votre logo en format PNG
- Préparez différentes tailles :
  - Android : 192x192px et 512x512px
  - iOS : 1024x1024px

## 2. Utiliser flutter_launcher_icons
1. Ajoutez la dépendance dans `pubspec.yaml` :
```yaml
dev_dependencies:
  flutter_launcher_icons: ^0.13.1

flutter_launcher_icons:
  android: "launcher_icon"
  ios: true
  image_path: "assets/icon/icon.png"
  min_sdk_android: 21 # Version minimum d'Android
  adaptive_icon_background: "#FFFFFF" # Couleur de fond pour Android
  adaptive_icon_foreground: "assets/icon/icon_foreground.png" # Logo pour Android
```

2. Placez votre logo dans le dossier `assets/icon/`

3. Exécutez la commande :
```bash
flutter pub get
flutter pub run flutter_launcher_icons
```

## 3. Configuration manuelle (alternative)

### Pour Android
1. Remplacez les fichiers dans :
   - `android/app/src/main/res/mipmap-hdpi/`
   - `android/app/src/main/res/mipmap-mdpi/`
   - `android/app/src/main/res/mipmap-xhdpi/`
   - `android/app/src/main/res/mipmap-xxhdpi/`
   - `android/app/src/main/res/mipmap-xxxhdpi/`

### Pour iOS
1. Ouvrez le projet dans Xcode
2. Dans Assets.xcassets, remplacez AppIcon
3. Ajoutez les différentes tailles requises

## 4. Mise à jour du nom de l'application

### Android
Modifiez `android/app/src/main/AndroidManifest.xml` :
```xml
<application
    android:label="Rampe Boccia"
    ...
>
```

### iOS
Modifiez `ios/Runner/Info.plist` :
```xml
<key>CFBundleName</key>
<string>Rampe Boccia</string>
``` 