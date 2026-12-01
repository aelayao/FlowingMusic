<<<<<<< HEAD
import 'package:flowing_music/elementos/fondo_claro.dart';
import 'package:flowing_music/elementos/texto.dart';
import 'package:flowing_music/listas.dart';
import 'package:flowing_music/temas/colores.dart';
import 'package:flowing_music/temas/tema_osc.dart';
=======

import 'package:flowing_music/elementos/texto.dart';
import 'package:flowing_music/listas.dart';
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
import 'package:material_ui/material_ui.dart';

import 'home.dart';

class ListasRepro extends StatefulWidget {
  final void Function(dynamic song)? onPlaySong;

  const ListasRepro({super.key, this.onPlaySong});

  @override
  State<ListasRepro> createState() => _ListasReproState();
}

class _ListasReproState extends State<ListasRepro> {
  PlaylistItem? _abierta;

<<<<<<< HEAD
  Widget _buildBackground(bool esClaro) {
    return Positioned.fill(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/listas_bg.png', fit: BoxFit.cover),
          if (esClaro) const FondoClaroPastel(variante: 2),
        ],
=======
  Widget _buildBackground() {
    final esOscuro =
        Theme.of(context).brightness == Brightness.dark;

    return Positioned.fill(
      child: Image.asset(
        esOscuro
            ? 'assets/listas_bg.png'
            : 'assets/listas_bg_claro.jpg',
        fit: BoxFit.cover,
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
      ),
    );
  }

  String _tituloCancion(dynamic s) {
    if (s is Map) {
      return (s['title'] ?? s['name'] ?? 'Sin título').toString();
    }

    try {
      return (s.title ?? s.name ?? 'Sin título').toString();
    } catch (_) {
      return s.toString();
    }
  }

  Widget _card({
    required String title,
    required String sub,
    required IconData icon,
    required VoidCallback onTap,
    required bool esClaro,
  }) {
<<<<<<< HEAD
    final textoNormal = esClaro ? negro : blanco;
    final textoSecundario =
        esClaro ? negro.withOpacity(0.75) : blanco.withOpacity(0.8);
=======
    final colores = Theme.of(context).colorScheme;
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f

    return Container(
      margin: const EdgeInsets.only(bottom: 12, left: 5, right: 5),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
<<<<<<< HEAD
          colors: esClaro
              ? [
                  blanco.withOpacity(0.38),
                  moradoClr.withOpacity(0.26),
                ]
              : [transpP, transpL],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border(
          bottom: BorderSide(
            color: esClaro ? rosaOsc.withOpacity(0.22) : negro,
            width: 5,
          ),
=======
          colors: [
            colores.primary.withValues(alpha: 0.75),
            colores.secondary.withValues(alpha: 0.75),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border(
          bottom: BorderSide(color: colores.primary, width: 5),
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
        ),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: ListTile(
<<<<<<< HEAD
          contentPadding:
              const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
=======
          contentPadding: const EdgeInsets.symmetric(
            vertical: 8,
            horizontal: 16,
          ),
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
          leading: Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [colores.primary, colores.secondary],
              ),
            ),
            child: Icon(
              icon,
              size: 30,
<<<<<<< HEAD
              color: esClaro ? blanco : rosa,
=======
              color: colores.onPrimary,
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
            ),
          ),
          title: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
<<<<<<< HEAD
            style: txtStyle(size: 16, color: textoNormal),
=======
            style: txtStyle(
              size: 16,
              color: colores.onSurface,
            ),
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
          ),
          subtitle: Text(
            sub,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
<<<<<<< HEAD
            style: txtStyle(size: 14, weight: regular, color: textoSecundario),
=======
            style: txtStyle(
              size: 14,
              weight: regular,
              color: colores.onSurface,
            ),
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
          ),
          onTap: onTap,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final playlists = ListasScreen.currentLists;
    final origenActual = ListasScreen.activeSourceName;
    final colores = Theme.of(context).colorScheme;

<<<<<<< HEAD
    return ValueListenableBuilder<bool>(
      valueListenable: esModoOscuroNotifier,
      builder: (context, esOscuro, _) {
        final esClaro = !esOscuro;
        final textoTitulo = esClaro ? rosaOsc : blanco;
        final colorIcono = esClaro ? rosaOsc : blanco;

        return Scaffold(
          extendBodyBehindAppBar: true,
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            shape: Border(
              top: BorderSide(
                color: esClaro ? rosaOsc.withOpacity(0.45) : moradoP,
                width: 5,
              ),
            ),
            title: Text(
              _abierta?.name ?? 'Listas',
              style: txtStyle(size: 20, color: textoTitulo),
            ),
            leading: IconButton(
              onPressed: () {
                if (_abierta != null) {
                  setState(() => _abierta = null);
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                  );
                }
              },
              icon: Icon(Icons.arrow_back, color: colorIcono),
            ),
=======
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        shape: Border(
          top: BorderSide(color: colores.primary, width: 5),
        ),
        title: Text(
          _abierta?.name ?? 'Listas',
          style: txtStyle(
            size: 20,
            color: colores.onSurface,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            if (_abierta != null) {
              setState(() => _abierta = null);
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HomeScreen(),
                ),
              );
            }
          },
          icon: Icon(
            Icons.arrow_back,
            color: colores.onSurface,
          ),
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          _buildBackground(),
          SafeArea(
            child: _abierta != null
                ? ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      for (final s in _abierta!.songs)
                        _card(
                          title: _tituloCancion(s),
                          sub: 'Reproducir',
                          icon: Icons.play_arrow_rounded,
                          onTap: () {
                            ListasScreen.activeQueue =
                                List.from(_abierta!.songs);
                            ListasScreen.activeSourceName =
                                _abierta!.name;
                            widget.onPlaySong?.call(s);
                          },
                        ),
                    ],
                  )
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      for (final p in playlists)
                        _card(
                          title: p.name,
                          sub: origenActual == p.name
                              ? '${p.songs.length} canciones · Aquí reprodujiste'
                              : '${p.songs.length} canciones',
                          icon: p.name == 'Favoritos'
                              ? Icons.favorite
                              : Icons.queue_music,
                          onTap: () => setState(() => _abierta = p),
                        ),
                    ],
                  ),
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
          ),
          body: Stack(
            fit: StackFit.expand,
            children: [
              _buildBackground(esClaro),
              SafeArea(
                child: _abierta != null
                    ? ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                          for (final s in _abierta!.songs)
                            _card(
                              esClaro: esClaro,
                              title: _tituloCancion(s),
                              sub: 'Reproducir',
                              icon: Icons.play_arrow_rounded,
                              onTap: () {
                                ListasScreen.activeQueue =
                                    List.from(_abierta!.songs);
                                ListasScreen.activeSourceName = _abierta!.name;
                                widget.onPlaySong?.call(s);
                              },
                            ),
                        ],
                      )
                    : ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                          for (final p in playlists)
                            _card(
                              esClaro: esClaro,
                              title: p.name,
                              sub: origenActual == p.name
                                  ? '${p.songs.length} canciones · Aquí reprodujiste'
                                  : '${p.songs.length} canciones',
                              icon: p.name == 'Favoritos'
                                  ? Icons.favorite
                                  : Icons.queue_music,
                              onTap: () => setState(() => _abierta = p),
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
