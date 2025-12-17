import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'core/theme/light_theme.dart';
import 'core/theme/dark_theme.dart';
import 'core/localization/app_localizations.dart';
import 'features/settings/settings_controller.dart';
import 'features/settings/notification_service.dart';
import 'features/home/home_screen.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialisation de Firebase
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    
    // Initialisation des notifications
    await NotificationService().initialize();
    
    debugPrint("Firebase initialized successfully");
  } catch (e) {
    debugPrint("Erreur d'initialisation Firebase: $e");
  }

  // Verrouiller l'orientation en portrait (sauf sur Web)
  if (!kIsWeb) {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SettingsController()),
      ],
      child: const SmartScanProApp(),
    ),
  );
}

class SmartScanProApp extends StatelessWidget {
  const SmartScanProApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Écouter les changements de paramètres
    final settingsController = Provider.of<SettingsController>(context);

    return MaterialApp(
      title: 'SmartScanPro',
      debugShowCheckedModeBanner: false,
      
      // Thèmes
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: settingsController.themeMode,
      
      // Localisation
      locale: settingsController.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      
      // Gestion de la direction du texte pour l'arabe (RTL)
      builder: (context, child) {
        return Directionality(
          textDirection: settingsController.locale.languageCode == 'ar' 
              ? TextDirection.rtl 
              : TextDirection.ltr,
          child: child!,
        );
      },
      
      home: const HomeScreen(),
    );
  }
}
