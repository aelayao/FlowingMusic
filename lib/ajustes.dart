import 'package:flowing_music/elementos/fondo_claro.dart';
import 'package:flowing_music/elementos/texto.dart';
import 'package:flowing_music/temas/colores.dart';
import 'package:flowing_music/temas/tema_clr.dart';
import 'package:flowing_music/temas/tema_osc.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AjustesScreen extends StatefulWidget {
  const AjustesScreen({super.key});

  /// Llama a esto en `main()` antes de `runApp` para cargar el tema guardado.
  static Future<void> cargarTemaGuardado() async {
    final prefs = await SharedPreferences.getInstance();
    final claro = prefs.getBool(_AjustesScreenState._keyTemaClaro) ?? false;
    esModoOscuroNotifier.value = !claro;
  }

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
      valueListenable: esModoOscuroNotifier,
      builder: (context, esOscuro, _) {
        final esClaro = !esOscuro;
        final tituloColor = esClaro ? rosaOsc : blanco;
        final labelColor = esClaro ? rosaOsc : azul;
        final barraColor = esClaro ? const Color(0xFF9DB2FF).withValues(alpha: 0.75) : rosaOsc;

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
                    boxShadow: [BoxShadow(color: barraColor.withValues(alpha: 0.5), blurRadius: 12, offset: const Offset(0, 4))],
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
                                Text('Cambiar colores a modo claro', style: txtStyle(size: 15, weight: regular, color: esClaro ? negro : blanco.withValues(alpha: 0.85))),
                              ],
                            ),
                          ),
                          Switch(
                            value: esClaro,
                            onChanged: _setTemaClaro,
                            activeThumbColor: blanco,
                            activeTrackColor: esClaro ? rosaOsc : azul,
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Divider(thickness: 1.2, color: esClaro ? rosaOsc.withValues(alpha: 0.45) : rosaClr.withValues(alpha: 0.65)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}