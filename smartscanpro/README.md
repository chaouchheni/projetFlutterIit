# SmartScanPro

Application Flutter de scan intelligent (QR, PDF, Traduction).

## ⚠️ Notes de Compatibilité

Cette application utilise **Google ML Kit** pour les fonctionnalités intelligentes (Scan QR, Traduction). Ces fonctionnalités sont **uniquement disponibles sur Android et iOS**.

- **Web / Windows** : L'application se lance, mais le Scanner et la Traduction sont désactivées (non supportés par les librairies natives).
- **Android / iOS** : Toutes les fonctionnalités sont actives.

## Configuration requise pour Windows
Si vous souhaitez compiler la version native Windows (même sans ML Kit), vous devez installer **Visual Studio 2022** avec la charge de travail **"Développement Desktop C++"**.

## 🚀 Fonctionnalités

- **Scanner QR Code** : Détection rapide via la caméra (ML Kit Vision).
- **Image vers PDF** : Conversion de photos (Galerie/Caméra) en fichier PDF partageable.
- **Traduction** : Traduction de texte hors-ligne (Français, Anglais, Arabe) via ML Kit Translation.
- **Historique** : Sauvegarde locale de tous les scans, PDFs et traductions.
- **Personnalisation** : Thème clair/sombre, changement de langue dynamique.

## 🛠 Configuration Requise

Avant de lancer l'application :

1.  **Configuration Firebase** :
    - Ajoutez le fichier `google-services.json` dans le dossier `android/app/`.
    - (Optionnel pour iOS) Ajoutez `GoogleService-Info.plist` dans `ios/Runner/`.

2.  **Permissions** :
    - L'application demande les permissions Caméra et Stockage au besoin.

3.  **Installation** :
    ```bash
    flutter pub get
    flutter run
    ```

## 🏗 Structure du Projet

Le projet suit une architecture propre (Clean Architecture simplifiée par fonctionnalités) :

- `lib/core` : Utilitaires, thèmes, localisation.
- `lib/features` : Modules fonctionnels (Home, QR, PDF, Traduction, History, Settings).
- `lib/shared` : Widgets réutilisables et modèles de données.

## 📦 Packages Principaux

- `google_mlkit_barcode_scanning`
- `google_mlkit_translation`
- `camera`
- `pdf` & `printing`
- `provider`
- `shared_preferences`

## 👨‍💻 Auteurs

Projet universitaire - SmartScan Team
