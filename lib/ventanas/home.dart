<<<<<<< HEAD
import 'package:flowing_music/ajustes.dart';
=======

>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
import 'package:flowing_music/elementos/canciones_ui.dart';
import 'package:flowing_music/elementos/fondo_claro.dart';
import 'package:flowing_music/elementos/mini_player.dart';
import 'package:flowing_music/elementos/texto.dart';
import 'package:flowing_music/listas.dart';
import 'package:flowing_music/reproductor/canciones_model.dart';
import 'package:flowing_music/reproductor/service_musica.dart';
import 'package:flowing_music/temas/colores.dart';
import 'package:flowing_music/temas/tema_osc.dart';
import 'package:material_ui/material_ui.dart';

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

<<<<<<< HEAD
  Widget _buildBackground(bool esClaro) {
    return Positioned.fill(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/home_bg.png', fit: BoxFit.cover),
          if (esClaro) const FondoClaroPastel(variante: 0),
        ],
=======
  Widget _buildBackground() {
    final esOscuro =
        Theme.of(context).brightness == Brightness.dark;

    return Positioned.fill(
      child: Image.asset(
        esOscuro
            ? 'assets/home_bg.png'
            : 'assets/home_bg_claro.jpg',
        fit: BoxFit.cover,
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
      ),
    );
  }

  @override
  void initState() {
    super.initState();
<<<<<<< HEAD
    _cargarCanciones();
    _tabController = TabController(length: 2, vsync: this);
  }

  Future<void> _cargarCanciones() async {
    setState(() => _isLoading = true);
    _canciones = await _serviceMusica.scanCancion();
    setState(() => _isLoading = false);
=======

    _tabController = TabController(
      length: 2,
      vsync: this,
    );

    _cargarCanciones();
  }

  Future<void> _cargarCanciones() async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
    });

    _canciones = await _serviceMusica.scanCancion();

    if (!mounted) return;

    setState(() {
      _isLoading = false;
    });
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
  }

  void _tapCancion(int idx) async {
    await _serviceMusica.play(idx);
<<<<<<< HEAD
=======

    if (!mounted) return;

>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
    setState(() {});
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
<<<<<<< HEAD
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
                                    blanco.withOpacity(0.45),
                                    moradoClr.withOpacity(0.35),
                                  ]
                                : [transpMo, transpM],
=======
    final colores = Theme.of(context).colorScheme;

    final esOscuro =
        Theme.of(context).brightness == Brightness.dark;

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
            color: esOscuro ? lila : rosaOsc,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.refresh,
              color: colores.primary,
            ),
            onPressed: _cargarCanciones,
          ),
          IconButton(
            icon: Icon(
              Icons.settings,
              color: colores.primary,
            ),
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
          _buildBackground(),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20.0,
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: colores.surface.withValues(
                        alpha: esOscuro ? 0.75 : 0.90,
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
                        color: colores.primary,
                      ),
                      labelColor: colores.onPrimary,
                      unselectedLabelColor: colores.onSurface,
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
                            mainAxisAlignment:
                                MainAxisAlignment.center,
                            children: [
                              CircularProgressIndicator(
                                color: colores.primary,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Buscando archivos de música...',
                                style: txtStyle(),
                              ),
                            ],
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
                          ),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(20),
                            bottomLeft: Radius.circular(20),
                            topRight: Radius.circular(20),
                          ),
                        ),
                        child: TabBar(
                          controller: _tabController,
<<<<<<< HEAD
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
=======
                          children: [
                            // Pestaña de canciones
                            _canciones.isEmpty
                                ? Center(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.music_off,
                                          size: 80,
                                          color: colores.primary,
                                        ),
                                        const SizedBox(height: 16),
                                        Text(
                                          'No se encontraron canciones. Descarga algunos archivos de audio y vuelve a intentarlo.',
                                          style: txtStyle(
                                            color: colores.secondary,
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        ElevatedButton(
                                          onPressed: _cargarCanciones,
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                colores.primary,
                                          ),
                                          child: Text(
                                            'Buscar de nuevo',
                                            style: txtStyle(),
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

                            // Pestaña de listas
                            ListasScreen(
                              deviceSongs: _canciones,
                              onPlaySong: (
                                song,
                                queue,
                                sourceName,
                              ) {
                                final idx =
                                    _canciones.indexOf(song);

                                if (idx != -1) {
                                  _tapCancion(idx);
                                }
                              },
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
                            ),
                            gradient: LinearGradient(
                              colors: esClaro
                                  ? [
                                      moradoClr.withOpacity(0.75),
                                      rosaClr.withOpacity(0.55),
                                    ]
                                  : [moradoClr, blanco],
                            ),
                          ),
                          labelColor: esClaro ? negro : moradoOsc,
                          unselectedLabelColor: esClaro
                              ? moradoOsc.withOpacity(0.85)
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
                    if (_serviceMusica.cancionAct != null)
                      MiniPlyr(
                        onTap: () => _reproductorOpen(context),
                        pause: () => setState(() {}),
                      ),
                  ],
                ),
<<<<<<< HEAD
              ),
            ],
=======

                // Mini reproductor
                if (_serviceMusica.cancionAct != null)
                  MiniPlyr(
                    onTap: () => _reproductorOpen(context),
                    pause: () async {
                      await _serviceMusica.pause();

                      if (mounted) {
                        setState(() {});
                      }
                    },
                  ),
              ],
            ),
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
          ),
        );
      },
    );
  }
}
