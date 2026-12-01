import 'package:flutter/material.dart';

import 'colores.dart';

ThemeData modoOscuro = ThemeData(
  colorScheme: ColorScheme.dark(
    surface: fondoM,
    primary: moradoMed,
    secondary: rosaOsc,
    inversePrimary: blanco,
  ),
);

final ValueNotifier<bool> esModoOscuroNotifier = ValueNotifier<bool>(true);