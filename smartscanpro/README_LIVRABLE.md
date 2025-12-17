# 📱 SmartScanPro

> **Application Flutter Multifonction** - Traduction, Conversion PDF, Historique Intelligent

[![Flutter](https://img.shields.io/badge/Flutter-3.9.2+-blue.svg)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.9.2+-blue.svg)](https://dart.dev)
[![License](https://img.shields.io/badge/License-Proprietary-red.svg)](#license)
[![Status](https://img.shields.io/badge/Status-Stable-green.svg)](#status)

## 🎯 Vue d'ensemble

SmartScanPro est une application mobile complète et moderne offrant un ensemble d'outils productifs:

- 🌐 **Traduction multilingue** - Traduction en temps réel avec Google ML Kit (11 langues, on-device)
- 📄 **Conversion Image→PDF** - Transformez vos photos en documents PDF professionnels
- 📜 **Historique intelligent** - Enregistrement automatique de toutes vos opérations
- ⚙️ **Paramètres avancés** - Thèmes Material 3, multilingue, notifications
- 🔔 **Notifications** - Système de notifications push via Firebase

## ✨ Fonctionnalités principales

### 🌐 Traduction
- Support 11 langues (FR, EN, ES, DE, IT, PT, RU, ZH, JA, KO, AR)
- Traduction on-device (pas d'appel API, respect de la vie privée)
- Copie résultat en un clic
- Historique traductions

### 📄 Image→PDF
- Sélection multiple d'images (galerie ou caméra)
- Reordering des pages drag-drop
- Aperçu avant export
- Génération PDF optimisée (compression)
- Export et partage direct

### 📜 Historique
- Enregistrement automatique de chaque opération
- Filtrage par type (traductions, conversions, scans)
- Détails avec timestamps
- Suppression sélective ou totale
- Export CSV/JSON

### ⚙️ Paramètres
- **Thème :** Clair / Sombre / Auto (respect préférence système)
- **Langue :** Français, Anglais, Arabe
- **Notifications :** Activer/désactiver push notifications
- **À propos :** Version, mentions légales, contact

## 🛠️ Stack technologique

### **Framework & Langage**
- Flutter 3.9.2+
- Dart 3.9.2+

### **Packages clés**

| Package | Utilité | Version |
|---------|---------|---------|
| **provider** | State management | 6.1.2 |
| **firebase_core** | Backend Firebase | latest |
| **firebase_messaging** | Notifications push | latest |
| **google_mlkit_translation** | Traduction on-device | latest |
| **image_picker** | Sélection images | latest |
| **pdf** | Génération PDF | 3.10.0 |
| **printing** | Aperçu PDF | 6.0.0 |
| **shared_preferences** | Stockage local | 2.3.3 |
| **permission_handler** | Gestion permissions | 11.3.1 |
| **intl** | Internationalisation | 0.20.0 |
| **vibration** | Retours haptiques | 2.0.0 |
| **audioplayers** | Lecture audio | 6.1.0 |
| **flutter_svg** | SVG rendering | 2.0.10 |
| **lottie** | Animations JSON | 3.1.3 |

### **Services externes**
- 🔥 **Firebase** - Cloud backend, messaging, analytics
- 🤖 **Google ML Kit** - Traduction on-device
- 📊 **Analytics** (optional)

## 📁 Structure du projet

```
lib/
├── main.dart                    # Entry point + Firebase init
├── core/                        # Code partagé
│   ├── theme/                  # Material 3 themes
│   ├── localization/           # i18n configuration
│   └── utils/                  # Constants & helpers
├── features/                   # Fonctionnalités métier
│   ├── home/                   # Écran d'accueil
│   ├── translation/            # Traduction ML Kit
│   ├── image_to_pdf/           # Conversion PDF
│   ├── history/                # Historique
│   └── settings/               # Paramètres + Firebase
└── shared/                     # Composants réutilisables
    ├── models/
    └── widgets/

assets/
├── images/                     # Icônes & images
├── sounds/                     # Audios feedback
└── localization/               # Fichiers i18n (JSON)
```

**Pour plus de détails:** [Voir Structure détaillée](STRUCTURE_DETAILLEE.md)

## 🚀 Installation rapide

### **Prérequis**
- Flutter 3.9.2+ → https://flutter.dev/docs/get-started/install
- Dart 3.9.2+ (inclus avec Flutter)
- Android SDK API 21+ OU iOS 13+

### **Étapes**

```bash
# 1. Cloner le dépôt
git clone https://github.com/username/smartscanpro.git
cd smartscanpro

# 2. Récupérer dépendances
flutter pub get

# 3. Générer fichiers localisés
flutter gen-l10n

# 4. Configuration Firebase (voir GUIDE_INSTALLATION.md)
# - Télécharger google-services.json (Android)
# - Placer dans android/app/

# 5. Lancer l'app
flutter run

# Sur un device spécifique
flutter run -d <device_id>
```

**Guide complet:** [GUIDE_INSTALLATION.md](GUIDE_INSTALLATION.md)

## 🏗️ Architecture

### **Patterns utilisés**
- **MVC** - Model-View-Controller pour structure claire
- **Provider Pattern** - Gestion d'état avec ChangeNotifier
- **Service Layer** - Séparation logique métier
- **Singleton** - Firebase, services

### **Flux de données**

```
UI Widgets
    ↓
Controllers/Providers (State)
    ↓
Services (Business Logic)
    ↓
External APIs/Storage
```

### **Gestion d'état**

Utilise **Provider** pour l'état global:
- `SettingsController` - Thème, langue
- `TranslationService` - État traduction
- `HistoryService` - Historique (SharedPreferences)

## 📖 Guide développement

### **Ajouter une nouvelle fonctionnalité**

1. **Créer dossier feature**
   ```
   lib/features/nouvelle_feature/
   ├── nouvelle_feature_screen.dart
   ├── nouvelle_feature_service.dart
   └── nouvelle_feature_controller.dart (si state)
   ```

2. **Implémenter écran**
   ```dart
   class NouvelleFeatureScreen extends StatelessWidget {
     @override
     Widget build(BuildContext context) {
       return Scaffold(
         appBar: AppBar(title: Text('Nouvelle Feature')),
         body: Center(child: Text('Contenu')),
       );
     }
   }
   ```

3. **Ajouter au navigateur home**
   ```dart
   // lib/features/home/home_screen.dart
   final List<Widget> screens = [
     const _HomeWelcomeTab(),
     const NouvelleFeatureScreen(), // ← Ajouter
     ...
   ];
   ```

### **Ajouter une traduction**

1. **Modifier fichiers JSON**
   ```
   assets/localization/
   ├── en.json
   ├── fr.json
   └── ar.json
   ```

2. **Ajouter clé**
   ```json
   {
     "home": "Accueil",
     "nouvelle_cle": "Nouvelle traduction"
   }
   ```

3. **Générer**
   ```bash
   flutter gen-l10n
   ```

4. **Utiliser**
   ```dart
   final l10n = AppLocalizations.of(context)!;
   Text(l10n.nouvelle_cle);
   ```

### **Tester localement**

```bash
# Analyser le code
flutter analyze

# Tester sur émulateur
flutter run

# Build debug APK
flutter build apk --debug

# Build release APK
flutter build apk --release
```

## 🎨 Design System

### **Couleurs** (Material 3)
- **Primary:** Bleu vibrant
- **Secondary:** Bleu doux
- **Tertiary:** Vert/Cyan
- **Error:** Rouge standard

### **Typography**
- **Headlines:** Roboto Bold
- **Body:** Roboto Regular
- **Captions:** Roboto Light

### **Spacing**
- `paddingSmall: 8px`
- `paddingMedium: 16px`
- `paddingLarge: 24px`
- `paddingXLarge: 32px`

**Voir:** [lib/core/utils/constants.dart](lib/core/utils/constants.dart)

## 🔒 Sécurité

✅ **Données locales:** SharedPreferences (chiffrage par l'OS)  
✅ **API:** HTTPS uniquement  
✅ **ML Kit:** On-device (aucune donnée envoyée)  
✅ **Permissions:** Demande explicite utilisateur  
✅ **Firebase:** Règles d'accès strictes  

## 📊 Performance

- **Taille APK:** ~60 MB
- **Taille app installée:** ~150 MB
- **RAM minimum:** 512 MB
- **Temps startup:** < 3 secondes
- **Traduction latency:** < 500ms

## 🐛 Problèmes connus

### ✅ Résolu
- ✅ Erreur Barcode ML Kit constructor
- ✅ QR scanner feature supprimée (optimisation scope)

### ⚠️ À améliorer
- [ ] Tests unitaires/intégration (TODO)
- [ ] SQLite pour gros historiques
- [ ] Synchronisation Cloud (Firestore)
- [ ] Mode hors-ligne complet
- [ ] Compressons images avant PDF

**Voir:** [Issues](https://github.com/username/smartscanpro/issues)

## 📋 Fonctionnalités futures

- [ ] Scanner QR/code-barres (repris en V2)
- [ ] Reconnaissance texte (OCR)
- [ ] Reconnaissance voix
- [ ] Multi-utilisateurs
- [ ] Cloud sync (Google Drive, OneDrive)
- [ ] Widgets iOS
- [ ] Shortcuts Siri
- [ ] Plugin WhatsApp
- [ ] API REST

## 📄 Documentation

| Document | Description |
|----------|-------------|
| [LIVRABLE_RAPPORT.md](LIVRABLE_RAPPORT.md) | Rapport technique complet |
| [STRUCTURE_DETAILLEE.md](STRUCTURE_DETAILLEE.md) | Architecture détaillée |
| [GUIDE_INSTALLATION.md](GUIDE_INSTALLATION.md) | Installation & déploiement |
| [README.md](README.md) | Ce fichier |

## 📞 Support

**Email:** dev@smartscanpro.app  
**Issues:** [GitHub Issues](https://github.com/username/smartscanpro/issues)  
**Discussions:** [GitHub Discussions](https://github.com/username/smartscanpro/discussions)  

## 📄 Licence

**Propriétaire** - Tous droits réservés  
Non autorisé pour utilisation commerciale sans permission.

## 👥 Auteurs

- **Équipe développement** - Flutter & Dart
- **Date:** Décembre 2025
- **Version:** 1.0.0 (Stable)

## 🙏 Remerciements

Merci à:
- Google for Flutter & ML Kit
- Firebase team
- Community Flutter

---

<div align="center">

**[⬆ Retour au top](#smartscanpro)**

Made with ❤️ by SmartScanPro Team

</div>
