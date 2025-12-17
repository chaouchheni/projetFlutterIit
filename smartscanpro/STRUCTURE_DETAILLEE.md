# 🏗️ STRUCTURE DÉTAILLÉE DU PROJET

## Répertoire racine

```
smartscanpro/
├── android/                           # Code natif Android
│   ├── app/
│   │   ├── build.gradle.kts          # Configuration build Android
│   │   └── src/
│   │       └── AndroidManifest.xml   # Permissions & configurations
│   ├── build.gradle.kts
│   ├── local.properties               # Chemins SDK
│   └── settings.gradle.kts
│
├── ios/                               # Code natif iOS
│   ├── Runner/
│   │   ├── Info.plist                # Configurations iOS
│   │   ├── AppDelegate.swift
│   │   └── GeneratedPluginRegistrant.h
│   ├── Runner.xcworkspace
│   └── Podfile
│
├── web/                               # Build web
│   ├── index.html
│   ├── manifest.json
│   └── firebase-messaging-sw.js
│
├── linux/                             # Build Linux
│   ├── CMakeLists.txt
│   └── runner/
│
├── macos/                             # Build macOS
│   ├── Runner.xcworkspace
│   └── Runner/
│
├── windows/                           # Build Windows
│   ├── CMakeLists.txt
│   └── runner/
│
├── lib/                               # 📦 CODE FLUTTER PRINCIPAL
│   ├── main.dart                      # Point d'entrée (Firebase init)
│   ├── firebase_options.dart          # Config Firebase auto-générée
│   │
│   ├── core/                          # 🔧 CODE PARTAGÉ
│   │   ├── localization/
│   │   │   └── app_localizations.dart # Gestion traductions (i18n)
│   │   │
│   │   ├── theme/
│   │   │   ├── light_theme.dart       # Thème Material 3 clair
│   │   │   └── dark_theme.dart        # Thème sombre
│   │   │
│   │   └── utils/
│   │       ├── constants.dart         # Couleurs, padding, sizes
│   │       └── helpers.dart           # Utilités (clipboard, dialogs)
│   │
│   ├── features/                      # 🎯 FONCTIONNALITÉS MÉTIER
│   │   │
│   │   ├── home/                      # Accueil
│   │   │   ├── home_screen.dart       # UI écran principal
│   │   │   │   ├── _HomeScreenContent (navigation)
│   │   │   │   └── _HomeWelcomeTab (welcome card)
│   │   │   └── home_controller.dart   # Gestion index navigation
│   │   │
│   │   ├── image_to_pdf/              # Conversion images → PDF
│   │   │   ├── image_to_pdf_screen.dart
│   │   │   │   ├── Sélection images (gallery/camera)
│   │   │   │   ├── Reorder pages
│   │   │   │   └── Bouttons (aperçu/export)
│   │   │   ├── image_to_pdf_service.dart
│   │   │   │   └── convertImagesToPdf() : génère PDF
│   │   │   └── pdf_preview_screen.dart
│   │   │       └── Aperçu PDF avant export
│   │   │
│   │   ├── translation/                # Traduction texte ML Kit
│   │   │   ├── translation_screen.dart
│   │   │   │   ├── Input texte
│   │   │   │   ├── Sélecteurs langue (source/cible)
│   │   │   │   ├── Bouton traduire
│   │   │   │   └── Affichage résultat
│   │   │   └── translation_service.dart
│   │   │       ├── initialize()
│   │   │       ├── downloadModel()
│   │   │       └── translate(text)
│   │   │
│   │   ├── history/                   # Historique
│   │   │   ├── history_screen.dart
│   │   │   │   ├── Liste historique avec timestamps
│   │   │   │   ├── Filtrage par type
│   │   │   │   └── Suppression items
│   │   │   └── history_service.dart
│   │   │       ├── addToHistory()
│   │   │       ├── getHistory()
│   │   │       ├── deleteItem()
│   │   │       └── clearHistory()
│   │   │
│   │   ├── settings/                  # Paramètres utilisateur
│   │   │   ├── settings_screen.dart
│   │   │   │   ├── Thème (clair/sombre/auto)
│   │   │   │   ├── Langue (FR/EN/AR)
│   │   │   │   ├── Notifications toggle
│   │   │   │   └── À propos
│   │   │   ├── settings_controller.dart
│   │   │   │   ├── isDarkMode (state)
│   │   │   │   ├── selectedLanguage (state)
│   │   │   │   ├── toggleDarkMode()
│   │   │   │   └── setLanguage()
│   │   │   └── notification_service.dart
│   │   │       ├── initialize() Firebase Messaging
│   │   │       └── showNotification()
│   │   │
│   │   └── qr_scanner/                # ❌ SUPPRIMÉE (placeholder uniquement)
│   │       ├── qr_scanner_screen.dart # Placeholder - Non utilisé
│   │       └── qr_scanner_service.dart# Neutralisé
│   │
│   └── shared/                        # 🔄 COMPOSANTS RÉUTILISABLES
│       ├── models/
│       │   └── scan_result.dart
│       │       └── ScanResult (id, content, type, timestamp)
│       │           └── ScanType: {translation, pdf} ✅ (qrCode supprimé)
│       │
│       └── widgets/
│           ├── custom_button.dart     # Bouton stylisé
│           │   └── CustomButton (text, icon, type, onPressed)
│           └── custom_app_bar.dart    # AppBar réutilisable
│               └── CustomAppBar
│
├── assets/                            # 📦 RESSOURCES
│   ├── images/                        # Icônes et images
│   │   └── (fichiers PNG/SVG)
│   │
│   ├── sounds/                        # Sons feedback
│   │   ├── scan.mp3
│   │   ├── success.mp3
│   │   └── error.mp3
│   │
│   └── localization/                  # Fichiers i18n JSON
│       ├── en.json                    # Anglais
│       ├── fr.json                    # Français
│       └── ar.json                    # Arabe
│
├── build/                             # Généré (build Flutter)
├── .dart_tool/                        # Cache Dart
│
├── pubspec.yaml                       # 📋 Dépendances Flutter
├── pubspec.lock                       # Versions lockées
├── analysis_options.yaml              # Règles linting
├── README.md                          # Documentation projet
└── LIVRABLE_RAPPORT.md                # 📄 Ce rapport

```

---

## 📦 Dépendances principales

### Core Flutter
- `flutter` (Material, Cupertino)
- `flutter_localizations` (i18n)

### Firebase & ML Kit
- `firebase_core` - Initialize Firebase
- `firebase_messaging` - Push notifications
- `google_mlkit_translation` - Traduction on-device
- ~~`google_mlkit_barcode_scanning`~~ (supprimé - QR Scanner feature removed)

### State Management
- `provider: ^6.1.2` - Reactive state

### Stockage
- `shared_preferences: ^2.3.3` - Prefs locales
- `path_provider: ^2.1.5` - Accès chemins système

### Multimédia
- `image_picker` - Sélection images
- `pdf: ^3.10.0` - Génération PDF
- `printing: ^6.0.0` - Aperçu/impression PDF

### Feedback utilisateur
- `vibration: ^2.0.0` - Retours haptiques
- `audioplayers: ^6.1.0` - Son

### UI
- `flutter_svg: ^2.0.10` - SVG vectors
- `lottie: ^3.1.3` - Animations
- `cupertino_icons: ^1.0.8` - Icônes iOS

### Utilitaires
- `intl` - Formatage dates/nombres
- `permission_handler: ^11.3.1` - Permissions
- `get: ^4.6.6` - Routes (optionnel)

---

## 🔄 Flux de données (Data Flow)

```
┌──────────────────────────────────────────────────────┐
│                 UTILISATEUR                          │
└────────┬─────────────────────────────────────────────┘
         │
         ▼
┌──────────────────────────────────────────────────────┐
│              WIDGETS (UI Screens)                    │
│  - TranslationScreen                                 │
│  - ImageToPdfScreen                                  │
│  - HistoryScreen                                     │
│  - SettingsScreen                                    │
└────────┬─────────────────────────────────────────────┘
         │
         ▼
┌──────────────────────────────────────────────────────┐
│          CONTROLLERS/PROVIDERS (State)               │
│  - SettingsController (isDarkMode, language)        │
│  - TranslationService                               │
│  - HistoryService                                    │
└────────┬─────────────────────────────────────────────┘
         │
         ▼
┌──────────────────────────────────────────────────────┐
│           SERVICES & BUSINESS LOGIC                  │
│  - TranslationService (ML Kit API)                   │
│  - ImageToPdfService (pdf package)                   │
│  - HistoryService (SharedPreferences)                │
│  - NotificationService (Firebase)                    │
└────────┬─────────────────────────────────────────────┘
         │
         ▼
┌──────────────────────────────────────────────────────┐
│          EXTERNAL APIS & STORAGE                     │
│  - Google ML Kit Translation (on-device)             │
│  - Firebase (notifications, remote config)           │
│  - SharedPreferences (données locales)               │
│  - File System (images, PDF)                         │
└──────────────────────────────────────────────────────┘
```

---

## 🎯 Fichiers clés par fonctionnalité

### **Traduction (Translation)**
1. `lib/features/translation/translation_screen.dart` - UI
2. `lib/features/translation/translation_service.dart` - ML Kit Logic
3. `assets/localization/*.json` - Textes i18n

### **Image→PDF (Conversion)**
1. `lib/features/image_to_pdf/image_to_pdf_screen.dart` - UI
2. `lib/features/image_to_pdf/image_to_pdf_service.dart` - Logic
3. `lib/features/image_to_pdf/pdf_preview_screen.dart` - Preview

### **Historique (History)**
1. `lib/features/history/history_screen.dart` - UI
2. `lib/features/history/history_service.dart` - SharedPreferences Logic
3. `lib/shared/models/scan_result.dart` - Model

### **Paramètres (Settings)**
1. `lib/features/settings/settings_screen.dart` - UI
2. `lib/features/settings/settings_controller.dart` - State
3. `lib/features/settings/notification_service.dart` - Firebase

### **Thème & Localisation**
1. `lib/core/theme/*.dart` - Material 3 Themes
2. `lib/core/localization/app_localizations.dart` - i18n helper
3. `assets/localization/*.json` - Strings

---

## 🔌 Intégrations externes

| Service | Package | Utilité |
|---------|---------|---------|(11 langues) |
| **Firebase Core** | `firebase_core` | Initialisation & configation` | Traduction on-device |
| **Firebase Core** | `firebase_core` | Initialisation |
| **Firebase Messaging** | `firebase_messaging` | Push notifications |
| **Image Picker** | `image_picker` | Sélection images |
| **PDF Generation** | `pdf` | Créer PDF |
| **Printing/Preview** | `printing` | Aperçu PDF |
| **Vibration** | `vibration` | Retours haptiques |
| **Audio** | `audioplayers` | Sons feedback |
| **Local Storage** | `shared_preferences` | Prefs utilisateur |
| **Paths** | `path_provider` | Accès fichiers |
| **Permissions** | `permission_handler` | Gestion perms |

---

## ✅ Checklist développement

- [x] Architecture MVC/MVVM
- [x] State management (Provider)
- [x] Internationalisation (3 langues)
- [x] Thèmes Material 3 (Traduction on-device)
- [x] Firebase initialisé (Core + Messaging)
- [x] Notifications push configurées
- [x] Historique fonctionnel (2 types: PDF, Traduction)
- [x] Générateur PDF avec preview
- [x] Code analysé (flutter analyze: 0 erreurs)
- [x] Permissions gérées (gallery, camera, notifications)
- [x] Responsive design (Material 3)
- [x] QR Scanner supprimé completement
- [x] Enum ScanType nettoyé (qrCode removed)
- [x] TabBar historique réduit (4→3 tabs)s
- [x] Responsive design
- [ ] Tests unitaires (TODO)
- [ ] Tests d'intégration (TODO)
- [ ] CI/CD pipeline (TODO)

---

**Fin de la structure détaillée**
