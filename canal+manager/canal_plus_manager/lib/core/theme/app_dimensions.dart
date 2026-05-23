import 'package:flutter/material.dart';

class AppDimensions {
  // Spacing
  static const xs   = 4.0;
  static const sm   = 8.0;
  static const md   = 16.0;
  static const lg   = 24.0;
  static const xl   = 32.0;
  static const xxl  = 48.0;

  // Border radius
  static const radiusSm  = 8.0;
  static const radiusMd  = 12.0;
  static const radiusLg  = 16.0;
  static const radiusXl  = 24.0;
  static const radiusFull = 100.0;

  // Composants
  static const buttonHeight    = 52.0;
  static const inputHeight     = 56.0;
  static const appBarHeight    = 64.0;
  static const bottomNavHeight = 72.0;
  static const sidebarWidth    = 256.0;
  static const cardElevation   = 0.0;

  // Ombres
  static const shadowCard = [
    BoxShadow(
      color: Color(0x0F000000),
      blurRadius: 16,
      offset: Offset(0, 4),
      spreadRadius: 0,
    ),
  ];
  static const shadowButton = [
    BoxShadow(
      color: Color(0x40E4002B),
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
  ];
}

class AppBreakpoints {
  static const mobile  = 600.0;
  static const tablet  = 900.0;
  static const desktop = 1200.0;
}
