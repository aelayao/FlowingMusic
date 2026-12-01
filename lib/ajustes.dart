<<<<<<< HEAD
import 'package:flowing_music/elementos/fondo_claro.dart';
import 'package:flowing_music/elementos/texto.dart';
import 'package:flowing_music/temas/colores.dart';
import 'package:flowing_music/temas/tema_clr.dart';
import 'package:flowing_music/temas/tema_osc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
=======

import 'package:material_ui/material_ui.dart';
import 'package:flowing_music/temas/control_tema.dart';
import 'package:flowing_music/temas/colores.dart';
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f

class AjustesScreen extends StatefulWidget {
  const AjustesScreen({super.key});

  @override
  State<AjustesScreen> createState() => _AjustesScreenState();
}

class _AjustesScreenState extends State<AjustesScreen> {
  static const _keyTemaClaro = 'flowing_music_tema_claro';

  Future<void> _setTemaClaro(bool claro) async {
    esModoOscuroNotifier.value = !claro;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyTemaClaro, claro);
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
<<<<<<< HEAD
      valueListenable: esModoOscuroNotifier,
      builder: (context, esOscuro, _) {
        final esClaro = !esOscuro;
        final tituloColor = esClaro ? rosaOsc : blanco;
        final labelColor = esClaro ? rosaOsc : azul;
        final barraColor = esClaro ? const Color(0xFF9DB2FF).withOpacity(0.75) : rosaOsc;

        return Theme(
          data: esClaro ? modoClaro : modoOscuro,
          child: Scaffold(
            extendBodyBehindAppBar: true,
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              titleSpacing: 0,
              leading: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.arrow_back_ios_new_rounded, color: tituloColor, size: 22),
              ),
              title: Text('Ajustes', style: txtStyle(size: 24, weight: bold, fam: russo, color: tituloColor)),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(12),
                child: Container(
                  height: 12,
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: barraColor,
                    boxShadow: [BoxShadow(color: barraColor.withOpacity(0.5), blurRadius: 12, offset: const Offset(0, 4))],
                  ),
                ),
              ),
            ),
            body: Stack(
              fit: StackFit.expand,
              children: [
                if (esClaro)
                  const FondoClaroPastel(variante: 1)
                else
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFF2B1334), Color(0xFF3E2247), Color(0xFF6B659B)],
                      ),
                    ),
                  ),
                SafeArea(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Tema Claro', style: txtStyle(size: 18, weight: bold, fam: russo, color: labelColor)),
                                Text('Cambiar colores a modo claro', style: txtStyle(size: 15, weight: regular, color: esClaro ? negro : blanco.withOpacity(0.85))),
                              ],
                            ),
                          ),
                          Switch(
                            value: esClaro,
                            onChanged: _setTemaClaro,
                            activeColor: blanco,
                            activeTrackColor: esClaro ? rosaOsc : azul,
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Divider(thickness: 1.2, color: esClaro ? rosaOsc.withOpacity(0.45) : rosaClr.withOpacity(0.65)),
                    ],
                  ),
                ),
              ],
            ),
          ),
=======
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
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
        );
      },
    );
  }
}
