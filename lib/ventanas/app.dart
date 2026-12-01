<<<<<<< HEAD
import 'package:flowing_music/temas/tema_clr.dart';
import 'package:flowing_music/temas/tema_osc.dart';
=======
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
import 'package:material_ui/material_ui.dart';

import 'home.dart';

<<<<<<< HEAD
=======
import 'package:flowing_music/temas/tema_osc.dart';
import 'package:flowing_music/temas/tema_clr.dart';
import 'package:flowing_music/temas/control_tema.dart';

>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
class FlowingMusicApp extends StatelessWidget {
  const FlowingMusicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
<<<<<<< HEAD
      valueListenable: esModoOscuroNotifier,
      builder: (context, esOscuro, _) {
        return MaterialApp(
          title: 'Flowing Music',
          debugShowCheckedModeBanner: false,
          theme: modoClaro,
          darkTheme: modoOscuro,
          themeMode: esOscuro ? ThemeMode.dark : ThemeMode.light,
=======
      valueListenable: modoOscuroNotifier,
      builder: (context, modoOscuroActivo, child) {
        return MaterialApp(
          title: 'Flowing Music',
          debugShowCheckedModeBanner: false,
          theme: modoOscuroActivo ? modoOscuro : modoClaro,
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
          home: const HomeScreen(),
        );
      },
    );
  }
}