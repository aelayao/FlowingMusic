
import 'package:material_ui/material_ui.dart';
import 'package:flowing_music/temas/control_tema.dart';
import 'package:flowing_music/temas/colores.dart';

class AjustesScreen extends StatelessWidget {
  const AjustesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: modoOscuroNotifier,
      builder: (context, modoOscuroActivo, child) {
        final oscuro = modoOscuroActivo;

        final colorFondo = oscuro ? fondoM : blanco;
        final colorTitulo = oscuro ? blanco : rosaOsc;
        final colorTexto = oscuro ? moradoClr : rosaOsc;
        final colorDescripcion = oscuro ? blanco : negro;
        final colorBarra = oscuro ? rosaOsc : moradoClr;
        final colorInterruptor = oscuro ? moradoMed : rosaOsc;
        final colorDivisor = oscuro ? rosaClr : rosaOsc;

        return Scaffold(
          backgroundColor: colorFondo,
          appBar: AppBar(
            title: Text(
              'Ajustes',
              style: TextStyle(
                color: colorTitulo,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            backgroundColor: Colors.transparent,
            elevation: 0,
            iconTheme: IconThemeData(
              color: colorTitulo,
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(20),
              child: Container(
                height: 20,
                margin: const EdgeInsets.symmetric(horizontal: 15),
                color: colorBarra,
              ),
            ),
          ),
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: oscuro
                    ? [
                        fondoM,
                        ply2,
                        aj,
                      ]
                    : [
                        blanco,
                        blanco,
                        moradoClr,
                      ],
              ),
            ),
            child: ListView(
              padding: const EdgeInsets.all(20.0),
              children: [
                SwitchListTile(
                  title: Text(
                    'Modo Oscuro',
                    style: TextStyle(
                      color: colorTexto,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    'Activar o desactivar tema oscuro',
                    style: TextStyle(
                      color: colorDescripcion,
                      fontSize: 16,
                    ),
                  ),
                  value: oscuro,
                  activeThumbColor: Colors.white,
                  activeTrackColor: colorInterruptor,
                  inactiveThumbColor: blanco,
                  inactiveTrackColor: colorInterruptor,
                  onChanged: (bool val) {
                    modoOscuroNotifier.value = val;
                  },
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),
                  child: Divider(
                    color: colorDivisor,
                    thickness: 1,
                  ),
                ),
                SwitchListTile(
                  title: Text(
                    'Reproducción Aleatoria',
                    style: TextStyle(
                      color: colorTexto,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    'Reproducir canciones en orden aleatorio',
                    style: TextStyle(
                      color: colorDescripcion,
                      fontSize: 16,
                    ),
                  ),
                  value: false,
                  activeThumbColor: Colors.white,
                  activeTrackColor: colorInterruptor,
                  inactiveThumbColor: blanco,
                  inactiveTrackColor: colorInterruptor,
                  onChanged: (bool val) {},
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
