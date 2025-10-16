import 'package:flutter/material.dart';

class AppTheme {
  // --- Colores --- //
  // 👇 Cambio aquí: Un naranja más suave y menos saturado para el acento.
  static const Color primaryColor = Color(0xFFF57C00); // Colors.orange.shade700
  static const Color accentColor = Colors.orangeAccent;
  static const Color textColor = Color(0xDD000000); 
  static const Color subtleTextColor = Color(0xFF616161);
  
  // 👇 Cambio aquí: Un degradado mucho más claro y suave.
  static const Gradient cardGradient = LinearGradient(
    colors: [
      Color(0xFFFFE0B2), // Equivalente a Colors.orange.shade100
      Color(0xFFFFCC80), // Equivalente a Colors.orange.shade200
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // --- Estilos de Texto (Sin cambios) --- //
  static const TextStyle headline1 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: textColor,
  );
  static const TextStyle caption = TextStyle(
    fontSize: 16,
    color: subtleTextColor,
  );
  static const TextStyle statValue = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: textColor,
  );
  static const TextStyle statLabel = TextStyle(
    fontSize: 14,
    color: subtleTextColor,
  );
  
  // --- Espaciado --- //
  static const double spacingSmall = 8.0;
  static const double spacingMedium = 16.0;
  static const double spacingLarge = 24.0;
}