import 'package:flutter/material.dart';

class AppColors {
  // Primaires Canal+
  static const canalRed     = Color(0xFFE4002B);   // Rouge signature
  static const canalRedDark = Color(0xFFB5001F);   // Rouge foncé (hover/pressed)
  static const canalBlack   = Color(0xFF0A0A0A);   // Noir profond
  
  // Neutres premium
  static const surface      = Color(0xFFF8F9FB);   // Fond app
  static const surfaceCard  = Color(0xFFFFFFFF);   // Fond cartes
  static const border       = Color(0xFFE8ECF0);   // Bordures subtiles
  static const divider      = Color(0xFFF0F2F5);   // Séparateurs
  
  // Texte
  static const textPrimary   = Color(0xFF0D1117);  // Titre principal
  static const textSecondary = Color(0xFF6B7280);  // Sous-titres
  static const textTertiary  = Color(0xFF9CA3AF);  // Placeholders
  
  // États sémantiques
  static const success      = Color(0xFF10B981);   // Vert succès
  static const successLight = Color(0xFFD1FAE5);   // Vert fond badge
  static const warning      = Color(0xFFF59E0B);   // Orange alerte
  static const warningLight = Color(0xFFFEF3C7);   // Orange fond badge
  static const error        = Color(0xFFEF4444);   // Rouge erreur
  static const errorLight   = Color(0xFFFEE2E2);   // Rouge fond badge
  static const info         = Color(0xFF3B82F6);   // Bleu info
  static const infoLight    = Color(0xFFDBEAFE);   // Bleu fond badge
  
  // Gradients
  static const gradientRed = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFE4002B), Color(0xFF8B0016)],
  );
  static const gradientDark = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A1A2E), Color(0xFF0A0A0A)],
  );
}
