
import 'package:flowing_music/elementos/texto.dart';
import 'package:flowing_music/listas.dart';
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

  Widget _buildBackground() {
    final esOscuro =
        Theme.of(context).brightness == Brightness.dark;

    return Positioned.fill(
      child: Image.asset(
        esOscuro
            ? 'assets/listas_bg.png'
            : 'assets/listas_bg_claro.jpg',
        fit: BoxFit.cover,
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
  }) {
    final colores = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 12, left: 5, right: 5),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            colores.primary.withValues(alpha: 0.75),
            colores.secondary.withValues(alpha: 0.75),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border(
          bottom: BorderSide(color: colores.primary, width: 5),
        ),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            vertical: 8,
            horizontal: 16,
          ),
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
              color: colores.onPrimary,
            ),
          ),
          title: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: txtStyle(
              size: 16,
              color: colores.onSurface,
            ),
          ),
          subtitle: Text(
            sub,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: txtStyle(
              size: 14,
              weight: regular,
              color: colores.onSurface,
            ),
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
          ),
        ],
      ),
    );
  }
}
