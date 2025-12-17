/// Écran principal de l'application
library;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/utils/constants.dart';
import 'home_controller.dart';
// Les imports des autres écrans seront ajoutés une fois créés
import '../image_to_pdf/image_to_pdf_screen.dart';
import '../translation/translation_screen.dart';
import '../settings/settings_screen.dart';
import '../history/history_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeController(),
      child: const _HomeScreenContent(),
    );
  }
}

class _HomeScreenContent extends StatelessWidget {
  const _HomeScreenContent();

  @override
  Widget build(BuildContext context) {
    // Récupérer le contrôleur pour l'état de navigation
    final controller = Provider.of<HomeController>(context);
    final l10n = AppLocalizations.of(context)!;

    // Liste des écrans (Placeholders pour l'instant)
    final List<Widget> screens = [
      const _HomeWelcomeTab(), // Onglet Accueil
      const ImageToPdfScreen(), // Onglet PDF
      const TranslationScreen(), // Onglet Traduction
      const SettingsScreen(), // Onglet Paramètres
    ];

    return Scaffold(
      body: screens[controller.currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: controller.currentIndex,
        onDestinationSelected: (index) => controller.setIndex(index),
        elevation: 8,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: l10n.home,
          ),
          // QR scanner removed
          NavigationDestination(
            icon: const Icon(Icons.picture_as_pdf_outlined),
            selectedIcon: const Icon(
              Icons.picture_as_pdf,
              color: AppColors.secondaryColor,
            ),
            label: 'PDF',
          ),
          NavigationDestination(
            icon: const Icon(Icons.translate_outlined),
            selectedIcon: const Icon(
              Icons.translate,
              color: AppColors.accentColor,
            ),
            label: l10n.translation,
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings),
            label: l10n.settings,
          ),
        ],
      ),
    );
  }
}

/// Contenu de l'onglet Accueil par défaut
class _HomeWelcomeTab extends StatelessWidget {
  const _HomeWelcomeTab();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // En-tête
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            l10n.welcome,
                            style: theme.textTheme.headlineLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryColor,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.history, size: 28),
                            color: AppColors.primaryColor,
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const HistoryScreen(),
                                ),
                              );
                            },
                            tooltip: l10n.history,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.appDescription,
                        style: theme.textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSizes.paddingXLarge),

            // Cartes de fonctionnalités
            Text(
              l10n.features,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppSizes.paddingMedium),

            _buildFeatureCard(
              context,
              title: l10n.imageToPdf,
              description: l10n.featurePdf,
              icon: Icons.picture_as_pdf,
              color: AppColors.secondaryColor,
              onTap: () => Provider.of<HomeController>(
                context,
                listen: false,
              ).setIndex(1),
            ),

            _buildFeatureCard(
              context,
              title: l10n.translation,
              description: l10n.featureTranslation,
              icon: Icons.translate,
              color: AppColors.accentColor,
              onTap: () => Provider.of<HomeController>(
                context,
                listen: false,
              ).setIndex(2),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: AppSizes.paddingMedium),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.borderRadius),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSizes.borderRadius),
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.paddingMedium),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 32),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
            ],
          ),
        ),
      ),
    );
  }
}
