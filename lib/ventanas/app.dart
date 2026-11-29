import 'package:material_ui/material_ui.dart';

import 'home.dart';

import 'package:flowing_music/temas/tema_osc.dart';
import 'package:flowing_music/temas/tema_clr.dart';
import 'package:flowing_music/temas/control_tema.dart';

class FlowingMusicApp extends StatelessWidget {
  const FlowingMusicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: modoOscuroNotifier,
      builder: (context, modoOscuroActivo, child) {
        return MaterialApp(
          title: 'Flowing Music',
          debugShowCheckedModeBanner: false,
          theme: modoOscuroActivo ? modoOscuro : modoClaro,
          home: const HomeScreen(),
        );
      },
    );
  }
}