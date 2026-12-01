import 'package:flowing_music/temas/tema_clr.dart';
import 'package:flowing_music/temas/tema_osc.dart';
import 'package:material_ui/material_ui.dart';

import 'home.dart';

class FlowingMusicApp extends StatelessWidget {
  const FlowingMusicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: esModoOscuroNotifier,
      builder: (context, esOscuro, _) {
        return MaterialApp(
          title: 'Flowing Music',
          debugShowCheckedModeBanner: false,
          theme: modoClaro,
          darkTheme: modoOscuro,
          themeMode: esOscuro ? ThemeMode.dark : ThemeMode.light,
          home: const HomeScreen(),
        );
      },
    );
  }
}