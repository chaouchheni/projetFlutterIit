/// AppBar personnalisé réutilisable
library;

import 'package:flutter/material.dart';
import '../../core/utils/constants.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool showBackButton;
  final VoidCallback? onBackCallback;
  final Color? backgroundColor;

  const CustomAppBar({
    super.key,
    required this.title,
    this.actions,
    this.showBackButton = true,
    this.onBackCallback,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return AppBar(
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20,
          fontFamily: AppTextStyles.fontFamily,
          color: backgroundColor != null 
              ? Colors.white 
              : (isDark ? AppColors.darkText : Colors.white),
        ),
      ),
      centerTitle: true,
      elevation: 0,
      backgroundColor: backgroundColor ?? theme.appBarTheme.backgroundColor,
      automaticallyImplyLeading: false, // On gère le bouton retour manuellement
      leading: showBackButton
          ? IconButton(
              icon: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: backgroundColor != null 
                    ? Colors.white 
                    : (isDark ? AppColors.darkText : Colors.white),
              ),
              onPressed: onBackCallback ?? () => Navigator.of(context).pop(),
              tooltip: 'Retour',
            )
          : null,
      actions: actions,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(AppSizes.borderRadiusLarge),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 10);
}
