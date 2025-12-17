/// Bouton personnalisé réutilisable
library;

import 'package:flutter/material.dart';
import '../../core/utils/constants.dart';

enum CustomButtonType { primary, secondary, outline }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final CustomButtonType type;
  final IconData? icon;
  final bool isLoading;
  final double? width;
  final Color? color;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.type = CustomButtonType.primary,
    this.icon,
    this.isLoading = false,
    this.width,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    // Définir les styles selon le type
    final isPrimary = type == CustomButtonType.primary;
    final isOutline = type == CustomButtonType.outline;
    
    // Couleur de fond
    Color backgroundColor;
    if (isOutline) {
      backgroundColor = Colors.transparent;
    } else {
      backgroundColor = color ?? (isPrimary ? AppColors.primaryColor : AppColors.secondaryColor);
    }
    
    // Couleur du texte/icône
    final textColor = isOutline ? (color ?? AppColors.primaryColor) : Colors.white;

    return SizedBox(
      width: width ?? double.infinity,
      height: 56, // Hauteur standard confortable
      child: isOutline
          ? OutlinedButton(
              onPressed: isLoading ? null : onPressed,
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: color ?? AppColors.primaryColor, width: 2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSizes.borderRadius),
                ),
              ),
              child: _buildContent(textColor),
            )
          : ElevatedButton(
              onPressed: isLoading ? null : onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: backgroundColor,
                foregroundColor: textColor,
                elevation: 4,
                shadowColor: backgroundColor.withValues(alpha: 0.4),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSizes.borderRadius),
                ),
              ),
              child: _buildContent(textColor),
            ),
    );
  }

  Widget _buildContent(Color textColor) {
    if (isLoading) {
      return SizedBox(
        height: 24,
        width: 24,
        child: CircularProgressIndicator(
          color: textColor,
          strokeWidth: 2.5,
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon, color: textColor),
          const SizedBox(width: 12),
        ],
        Text(
          text,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: textColor,
            fontFamily: AppTextStyles.fontFamily,
          ),
        ),
      ],
    );
  }
}
