# Configuration GitLab

## 1. Initialisation locale
```bash
# Dans le dossier du projet
git init
git add .
git commit -m "Initial commit"
```

## 2. Création du projet sur GitLab
1. Connectez-vous à GitLab
2. Cliquez sur "New Project"
3. Choisissez "Create blank project"
4. Donnez un nom : "rampe-boccia-control"
5. Choisissez la visibilité (Public/Private)
6. Cliquez sur "Create project"

## 3. Lier le projet local à GitLab
```bash
git remote add origin https://gitlab.com/votre-username/rampe-boccia-control.git
git branch -M main
git push -u origin main
```

## 4. Fichiers à ignorer
Assurez-vous d'avoir un `.gitignore` approprié :
```
# Flutter/Dart
.dart_tool/
.flutter-plugins
.flutter-plugins-dependencies
.packages
build/
.pub-cache/
.pub/

# Android
**/android/**/gradle-wrapper.jar
**/android/.gradle
**/android/captures/
**/android/gradlew
**/android/gradlew.bat
**/android/local.properties
**/android/**/GeneratedPluginRegistrant.java

# iOS
**/ios/**/*.mode1v3
**/ios/**/*.mode2v3
**/ios/**/*.moved-aside
**/ios/**/*.pbxuser
**/ios/**/*.perspectivev3
**/ios/**/*sync/
**/ios/**/.sconsign.dblite
**/ios/**/.tags*
**/ios/**/.vagrant/
**/ios/**/DerivedData/
**/ios/**/Icon?
**/ios/**/Pods/
**/ios/**/.symlinks/
**/ios/**/profile
**/ios/**/xcuserdata
**/ios/.generated/
**/ios/Flutter/App.framework
**/ios/Flutter/Flutter.framework
**/ios/Flutter/Generated.xcconfig
**/ios/Flutter/app.flx
**/ios/Flutter/app.zip
**/ios/Flutter/flutter_assets/
**/ios/ServiceDefinitions.json
**/ios/Runner/GeneratedPluginRegistrant.*
```

## 5. Mise à jour régulière
```bash
# Pour mettre à jour
git add .
git commit -m "Description des changements"
git push

# Pour récupérer les changements
git pull
```