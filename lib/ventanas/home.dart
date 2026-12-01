import 'package:flowing_music/ajustes.dart';
import 'package:flowing_music/elementos/canciones_ui.dart';
import 'package:flowing_music/elementos/fondo_claro.dart';
import 'package:flowing_music/elementos/mini_player.dart';
import 'package:flowing_music/elementos/texto.dart';
import 'package:flowing_music/listas.dart';
import 'package:flowing_music/reproductor/canciones_model.dart';
import 'package:flowing_music/reproductor/service_musica.dart';
import 'package:flowing_music/temas/colores.dart';
import 'package:flowing_music/temas/tema_osc.dart';
import 'package:flutter/material.dart';

import 'reproductor.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final ServiceMusica _serviceMusica = ServiceMusica();

  List<Cancion> _canciones = [];
  bool _isLoading = true;

  Widget _buildBackground(bool esClaro) {
    return Positioned.fill(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/home_bg.png', fit: BoxFit.cover),
          if (esClaro) const FondoClaroPastel(variante: 0),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _cargarCanciones();
    _tabController = TabController(length: 2, vsync: this);
  }

  Future<void> _cargarCanciones() async {
    setState(() => _isLoading = true);
    _canciones = await _serviceMusica.scanCancion();
    setState(() => _isLoading = false);
  }

  void _tapCancion(int idx) async {
    if (idx >= 0 && idx < _canciones.length) {
      cancionActualNotifier.value = _canciones[idx];
    }
    setState(() {});
    await _serviceMusica.play(idx);
    if (mounted) {
      setState(() {});
    }
  }

  void _reproductorOpen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const Reproductor(),
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: esModoOscuroNotifier,
      builder: (context, esOscuro, _) {
        final esClaro = !esOscuro;
        final colorTitulo = esClaro ? rosaOsc : lila;
        final colorIcono = esClaro ? moradoMed : azul;
        final textoEstado = esClaro ? negro : blanco;

        return Scaffold(
          extendBodyBehindAppBar: true,
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            title: Text(
              "Flowing Music",
              style: TextStyle(
                fontFamily: 'RussoOne',
                fontSize: 30,
                decoration: TextDecoration.underline,
                decorationColor: colorTitulo,
                color: colorTitulo,
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.refresh, color: colorIcono),
                onPressed: _cargarCanciones,
              ),
              IconButton(
                icon: Icon(Icons.settings, color: colorIcono),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AjustesScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
          body: Stack(
            fit: StackFit.expand,
            children: [
              _buildBackground(esClaro),
              SafeArea(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: esClaro
                                ? [
                                    blanco.withValues(alpha: 0.45),
                                    moradoClr.withValues(alpha: 0.35),
                                  ]
                                : [transpMo, transpM],
                          ),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(20),
                            bottomLeft: Radius.circular(20),
                            topRight: Radius.circular(20),
                          ),
                        ),
                        child: TabBar(
                          controller: _tabController,
                          indicatorSize: TabBarIndicatorSize.tab,
                          dividerColor: Colors.transparent,
                          labelStyle: const TextStyle(
                            fontFamily: 'Gabarito',
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                          indicator: BoxDecoration(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(20),
                              bottomLeft: Radius.circular(20),
                            ),
                            gradient: LinearGradient(
                              colors: esClaro
                                  ? [
                                      moradoClr.withValues(alpha: 0.75),
                                      rosaClr.withValues(alpha: 0.55),
                                    ]
                                  : [moradoClr, blanco],
                            ),
                          ),
                          labelColor: esClaro ? negro : moradoOsc,
                          unselectedLabelColor: esClaro
                              ? moradoOsc.withValues(alpha: 0.85)
                              : negro,
                          tabs: const [
                            Tab(text: 'Canciones'),
                            Tab(text: 'Listas'),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: _isLoading
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CircularProgressIndicator(color: colorIcono),
                                  const SizedBox(height: 16),
                                  Text(
                                    'Buscando archivos de música...',
                                    style: txtStyle(color: textoEstado),
                                  ),
                                ],
                              ),
                            )
                          : TabBarView(
                              controller: _tabController,
                              children: [
                                _canciones.isEmpty
                                    ? Center(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.music_off,
                                              size: 80,
                                              color: colorTitulo,
                                            ),
                                            const SizedBox(height: 16),
                                            Text(
                                              'No se encontraron canciones. Descarga algunos archivos de audio y vuelve a intentarlo.',
                                              style: txtStyle(color: rosaOsc),
                                            ),
                                            const SizedBox(height: 16),
                                            ElevatedButton(
                                              onPressed: _cargarCanciones,
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: esClaro
                                                    ? rosaOsc
                                                    : moradoP,
                                              ),
                                              child: Text(
                                                'Buscar de nuevo',
                                                style: txtStyle(
                                                  color: esClaro
                                                      ? blanco
                                                      : textoEstado,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    : ListView.builder(
                                        padding: const EdgeInsets.all(16),
                                        itemCount: _canciones.length,
                                        itemBuilder: (context, idx) {
                                          return SongTile(
                                            cancion: _canciones[idx],
                                            isPlaying:
                                                _serviceMusica.currentIndex ==
                                                idx,
                                            onTap: () {
                                              ListasScreen.activeQueue =
                                                  List.from(_canciones);
                                              ListasScreen.activeSourceName =
                                                  'Canciones';
                                              _tapCancion(idx);
                                            },
                                          );
                                        },
                                      ),
                                ListasScreen(
                                  deviceSongs: _canciones,
                                  onPlaySong: (song, queue, sourceName) {
                                    final idx = _canciones.indexOf(song);
                                    if (idx != -1) {
                                      _tapCancion(idx);
                                    }
                                  },
                                ),
                              ],
                            ),
                    ),
                    ValueListenableBuilder<Cancion?>(
                      valueListenable: cancionActualNotifier,
                      builder: (context, cancionNotifier, _) {
                        if (cancionNotifier == null &&
                            _serviceMusica.cancionAct == null) {
                          return const SizedBox.shrink();
                        }
                        return MiniPlyr(
                          onTap: () => _reproductorOpen(context),
                          pause: () => setState(() {}),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}