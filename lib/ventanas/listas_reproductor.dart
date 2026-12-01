import 'package:flowing_music/elementos/fondo_claro.dart';
import 'package:flowing_music/elementos/texto.dart';
import 'package:flowing_music/listas.dart';
import 'package:flowing_music/reproductor/canciones_model.dart';
import 'package:flowing_music/reproductor/service_musica.dart';
import 'package:flowing_music/temas/colores.dart';
import 'package:flowing_music/temas/tema_osc.dart';
import 'package:flutter/material.dart';

class ListasRepro extends StatefulWidget {
  final void Function(dynamic song)? onPlaySong;

  const ListasRepro({super.key, this.onPlaySong});

  @override
  State<ListasRepro> createState() => _ListasReproState();
}

class _ListasReproState extends State<ListasRepro> {
  PlaylistItem? _abierta;

  Widget _buildBackground(bool esClaro) {
    return Positioned.fill(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/listas_bg.png', fit: BoxFit.cover),
          if (esClaro) const FondoClaroPastel(variante: 2),
        ],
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
    final textoNormal = esClaro ? negro : blanco;
    final textoSecundario =
        esClaro ? negro.withValues(alpha: 0.75) : blanco.withValues(alpha: 0.8);

    return Container(
      margin: const EdgeInsets.only(bottom: 12, left: 5, right: 5),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: esClaro
              ? [
                  blanco.withValues(alpha: 0.38),
                  moradoClr.withValues(alpha: 0.26),
                ]
              : [transpP, transpL],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border(
          bottom: BorderSide(
            color: esClaro ? rosaOsc.withValues(alpha: 0.22) : negro,
            width: 5,
          ),
        ),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: ListTile(
          contentPadding:
              const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          leading: Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [rosaClr, rosaOsc],
              ),
            ),
            child: Icon(
              icon,
              size: 30,
              color: esClaro ? blanco : rosa,
            ),
          ),
          title: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: txtStyle(size: 16, color: textoNormal),
          ),
          subtitle: Text(
            sub,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: txtStyle(size: 14, weight: regular, color: textoSecundario),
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
                color: esClaro ? rosaOsc.withValues(alpha: 0.45) : moradoP,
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
                } else if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                }
              },
              icon: Icon(Icons.arrow_back, color: colorIcono),
            ),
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
                              onTap: () async {
                                ListasScreen.activeQueue =
                                    List.from(_abierta!.songs);
                                ListasScreen.activeSourceName = _abierta!.name;
                                if (s is Cancion) {
                                  cancionActualNotifier.value = s;
                                  final servicio = ServiceMusica();
                                  final idx = servicio.songs.indexWhere(
                                    (c) => c.path == s.path,
                                  );
                                  if (idx != -1) {
                                    await servicio.play(idx);
                                  }
                                }
                                widget.onPlaySong?.call(s);
                                if (context.mounted &&
                                    Navigator.canPop(context)) {
                                  Navigator.pop(context);
                                }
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