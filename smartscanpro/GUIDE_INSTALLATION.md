# 🚀 GUIDE INSTALLATION & DÉPLOIEMENT

**SmartScanPro** - Application Flutter Multifonction  
**Version :** 1.0.0  
**Date :** 17 Décembre 2025

---

## 📋 TABLE DES MATIÈRES

1. [Prérequis système](#prérequis-système)
2. [Installation locale](#installation-locale)
3. [Configuration Firebase](#configuration-firebase)
4. [Build & déploiement](#build--déploiement)
5. [Troubleshooting](#troubleshooting)

---

## 💻 Prérequis système

### **Versions minimales requises**

```
Flutter        : 3.9.2+
Dart           : 3.9.2+
Android SDK    : API 21+ (Android 5.0)
iOS            : 13.0+
Java/Kotlin    : JDK 11+
```

### **Vérifier les installations**

```bash
# Flutter
flutter --version

# Dart
dart --version

# Disponibilité Android/iOS
flutter doctor
```

### **Réponse attendue flutter doctor**

```
Doctor summary (to see all details, run flutter doctor -v):
[✓] Flutter (Channel stable, 3.9.2, on Windows 11, locale fr_FR)
[✓] Windows Version (Windows 10 version 22H2 or newer)
[✓] Android toolchain - develop for Android devices
[✓] Java (version 11.0.x)
[✓] Kotlin (version 1.x.x)
[✓] VS Code (version 1.x)
[✓] Connected device (1 available)

• No issues found!
```

---

## 🔧 Installation locale

### **Étape 1 : Cloner le projet**

```bash
# Via Git
git clone https://github.com/votre-username/smartscanpro.git
cd smartscanpro

# OU si fichier ZIP fourni
unzip smartscanpro.zip
cd smartscanpro
```

### **Étape 2 : Récupérer les dépendances**

```bash
# Nettoyer cache éventuellement
flutter clean

# Récupérer toutes les dépendances
flutter pub get

# Ou avec upgrade
flutter pub upgrade
```

### **Étape 3 : Générer les fichiers localisés**

```bash
# Génère les fichiers i18n depuis assets/localization/
flutter gen-l10n

# Fichiers générés dans: lib/generated_l10n/
```

### **Étape 4 : Vérifier l'analyse du code**

```bash
# Analyser le code
flutter analyze

# Résultat attendu: < 30 issues (warnings/info seulement)
```

### **Étape 5 : Tester sur émulateur**

```bash
# Lister appareils disponibles
flutter devices

# Exemple de réponse:
# 1 connected device:
# • Android SDK built for x86 (emulator-5554) • emulator-5554 • android-x86 • Android 12 (API 31) (emulator)

# Lancer l'app
flutter run

# Ou sur un device spécifique
flutter run -d emulator-5554
```

---

## 🔥 Configuration Firebase

### **Prérequis Firebase**

- Compte Google (Gmail)
- Firebase Console : https://console.firebase.google.com/
- Projet Firebase créé

### **Configuration Android**

#### 1️⃣ Télécharger `google-services.json`

```
Firebase Console
  → Votre Projet
    → Paramètres du projet (⚙️)
      → Fichier de configuration
        → Télécharger (google-services.json)
```

#### 2️⃣ Placer le fichier

```
smartscanpro/
└── android/
    └── app/
        └── google-services.json    ← PLACER ICI
```

#### 3️⃣ Vérifier build.gradle

**File: `android/build.gradle.kts`**

```kotlin
plugins {
    id("com.google.gms.google-services") version "4.4.0" apply false
}
```

**File: `android/app/build.gradle.kts`**

```kotlin
plugins {
    id("com.android.application")
    id("kotlin-android")
    id("com.google.gms.google-services")  // ← Important
}
```

---

### **Configuration iOS**

#### 1️⃣ Télécharger `GoogleService-Info.plist`

```
Firebase Console
  → Votre Projet
    → Paramètres du projet (⚙️)
      → Fichier de configuration
        → Télécharger (GoogleService-Info.plist)
```

#### 2️⃣ Ajouter via Xcode

```bash
# Ouvrir projet Xcode
open ios/Runner.xcworkspace

# Dans Xcode:
# 1. Right-click sur "Runner"
# 2. "Add Files to Runner"
# 3. Sélectionner GoogleService-Info.plist
# 4. Cocher "Copy items if needed"
# 5. Select target "Runner"
# 6. Ajouter
```

#### 3️⃣ Vérifier CocoaPods

```bash
cd ios
pod install --repo-update
cd ..
```

---

## 🏗️ Build & Déploiement

### **Build Debug (Développement)**

#### **Android Debug APK**

```bash
# APK debug
flutter build apk --debug

# Localisé: build/app/outputs/apk/debug/app-debug.apk
```

#### **iOS Debug**

```bash
flutter build ios --debug

# Via Xcode ensuite pour deployer sur device
open ios/Runner.xcworkspace
```

---

### **Build Release (Production)**

#### **Android Release APK**

```bash
# Générer APK release
flutter build apk --release

# Localisé: build/app/outputs/apk/release/app-release.apk

# Taille: ~50-80 MB
```

#### **Android App Bundle (Play Store)**

```bash
# Générer AAB pour Google Play
flutter build appbundle --release

# Localisé: build/app/outputs/bundle/release/app-release.aab

# Avantage: Téléchargement adapté à l'appareil
```

#### **iOS Release**

```bash
# Générer build iOS
flutter build ios --release

# Via Xcode pour App Store:
open ios/Runner.xcworkspace
# → Product → Archive → Distribute App → App Store
```

#### **Web Release**

```bash
# Build web optimisé
flutter build web --release

# Fichiers localisés: build/web/
# Déployer le contenu sur un serveur web

# Optionnel: Servir localement pour test
flutter run -d chrome
```

---

### **Linux & Windows**

```bash
# Linux
flutter build linux --release
# Localisé: build/linux/x64/release/bundle/

# Windows
flutter build windows --release
# Localisé: build/windows/runner/Release/
```

---

## 📱 Installation sur device physique

### **Android Device**

```bash
# 1. Activer USB Debugging sur phone
# Settings → Developer Options → USB Debugging

# 2. Connecter via USB

# 3. Lister devices
flutter devices

# 4. Installer APK
flutter install -d <device-id>

# Ou directement via:
flutter run -d <device-id>
```

### **iOS Device**

```bash
# 1. Connecter iPhone via USB

# 2. Setup provisioning (Xcode)
open ios/Runner.xcworkspace

# 3. Sélectionner device cible et Build

# 4. Installer app depuis Xcode
```

---

## 🧪 Test avant mise en production

### **Vérifications requises**

- [ ] `flutter analyze` passe (max 30 warnings)
- [ ] `flutter run` fonctionne en debug
- [ ] Test sur Android (min API 21)
- [ ] Test sur iOS (min iOS 13)
- [ ] Test web sur Chrome/Firefox
- [ ] Vérifier permissions demandées
- [ ] Vérifier Firebase logging
- [ ] Tester traduction (FR/EN/AR)
- [ ] Tester Image→PDF
- [ ] Tester historique
- [ ] Tester notifications

### **Checklist fonctionnalités**

```bash
# Test 1: Traduction
- Lancer app
- Aller à "Traduction"
- Taper texte en français
- Sélectionner "Anglais" comme cible
- Cliquer "Traduire"
- ✓ Résultat en anglais

# Test 2: Image→PDF
- Aller à "Image → PDF"
- Ajouter une image
- Cliquer "Aperçu"
- Exporter PDF
- ✓ Fichier créé

# Test 3: Historique
- Effectuer une traduction
- Aller à "Historique"
- ✓ Traduction visible dans historique

# Test 4: Paramètres
- Aller à "Paramètres"
- Changer thème (Sombre/Clair)
- Changer langue (FR→EN)
- ✓ App mise à jour immédiatement
```

---

## ⚠️ Troubleshooting

### **Problème: "Permission denied" lors du build**

```bash
# Solution 1: Nettoyer et reconstruire
flutter clean
flutter pub get
flutter run

# Solution 2: Sur macOS/Linux
chmod +x gradlew
```

### **Problème: "No connected devices"**

```bash
# Android: Créer émulateur
flutter emulators --create --name pixel_5

# Lister émulateurs
flutter emulators

# Lancer émulateur
flutter emulators --launch pixel_5

# Puis:
flutter devices
```

### **Problème: "Firebase not initialized"**

```bash
# Vérifier google-services.json existe dans android/app/
# Vérifier GoogleService-Info.plist dans Xcode

# Nettoyer et rebuild
flutter clean
flutter pub get
flutter run
```

### **Problème: "ML Kit model download failed"**

```dart
// Solution dans le code:
try {
  await translator.downloadModel();
} catch (e) {
  print('Modèle déjà téléchargé ou erreur: $e');
}
```

### **Problème: "APK est trop volumineux"**

```bash
# Analyser taille
flutter build apk --analyze-size

# Enable proguard/minification
# File: android/app/build.gradle.kts
# Ajouter:
# minifyEnabled true
# shrinkResources true
```

### **Problème: Erreur Dart SDK version**

```bash
# Vérifier version requise dans pubspec.yaml
# Doit être: sdk: ^3.9.2

# Ou utilisez latest Flutter
flutter upgrade
```

---

## 📦 Versionning

**Format:** `MAJOR.MINOR.PATCH+BUILD`

**Exemple:** `1.0.0+1`

### **Mise à jour version**

**File: `pubspec.yaml`**

```yaml
version: 1.0.0+1  # 1.0.0 = version app, 1 = build number

# Avant chaque release:
# 1.0.1 = patch (bugfix)
# 1.1.0 = minor (nouvelles features)
# 2.0.0 = major (breaking changes)
```

**Android:**
```
android/app/build.gradle.kts

android {
    defaultConfig {
        versionCode 1        # Incrémenter chaque release
        versionName "1.0.0"  # À jour avec pubspec.yaml
    }
}
```

---

## 📝 Notes de production

✅ **Avant Play Store:**
1. Tester sur min 5 devices physiques
2. Vérifier permissions minimum nécessaires
3. Optimiser taille APK
4. Configurer Firebase en production
5. Préparer privacy policy & terms

✅ **Avant App Store:**
1. Tester sur min 2 devices physiques
2. Préparer screenshots pour App Store
3. Créer app store listing (description, keywords)
4. Configurer TestFlight builds
5. Obtenir certificats développeur Apple

---

## 🔗 Ressources utiles

- Flutter Docs: https://flutter.dev/docs
- Firebase Docs: https://firebase.google.com/docs
- Google ML Kit: https://developers.google.com/ml-kit
- Dart Packages: https://pub.dev/
- GitHub Actions: https://github.com/features/actions

---

**Fin du guide installation | SmartScanPro v1.0.0**
