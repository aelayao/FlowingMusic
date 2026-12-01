import 'dart:convert';

import 'package:flowing_music/elementos/texto.dart';
import 'package:flowing_music/reproductor/canciones_model.dart';
import 'package:flowing_music/reproductor/service_musica.dart';
import 'package:flowing_music/temas/colores.dart';
import 'package:flowing_music/temas/tema_osc.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PlaylistItem {
  final String name;
  final List<dynamic> songs;

  PlaylistItem({required this.name, List<dynamic>? songs})
    : songs = songs ?? [];
}

class ListasScreen extends StatefulWidget {
  final List<dynamic> deviceSongs;
  final void Function(dynamic song, List<dynamic> queue, String sourceName)?
  onPlaySong;
  static List<dynamic> activeQueue = [];
  static String activeSourceName = 'Canciones';
  static PlaylistItem? pendingOpen;
  static List<PlaylistItem> get currentLists =>
      _ListasScreenState.currentLists;

  const ListasScreen({
    super.key,
    this.deviceSongs = const [],
    this.onPlaySong,
  });

  static void openActiveInListas(
    BuildContext context, {
    int tabIndex = 1,
    TabController? tabController,
  }) {
    tabController?.animateTo(tabIndex);

    final found = currentLists.cast<PlaylistItem?>().firstWhere(
      (p) => p?.name == activeSourceName,
      orElse: () => null,
    );
    pendingOpen =
        found ??
        PlaylistItem(name: activeSourceName, songs: List.from(activeQueue));
    _ListasScreenState.instance?._syncPending();
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  @override
  State<ListasScreen> createState() => _ListasScreenState();
}

class _ListasScreenState extends State<ListasScreen>
    with AutomaticKeepAliveClientMixin {
  static const _key = 'flowing_music_playlists_v1';
  static List<PlaylistItem> currentLists = [
    PlaylistItem(name: 'Favoritos'),
  ];
  static _ListasScreenState? instance;

  PlaylistItem? _selected;
  bool _creating = false, _picking = false;
  final TextEditingController _ctrl = TextEditingController();

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    instance = this;
    _loadSaved();
    _syncPending();
  }

  @override
  void dispose() {
    if (instance == this) instance = null;
    _ctrl.dispose();
    super.dispose();
  }

  void _syncPending() {
    if (ListasScreen.pendingOpen != null && mounted) {
      setState(() {
        _selected = ListasScreen.pendingOpen;
        _picking = false;
      });
      ListasScreen.pendingOpen = null;
    }
  }

  String _songId(dynamic s) {
    if (s is Map) {
      return (s['data'] ?? s['uri'] ?? s['id'] ?? s['title'] ?? s).toString();
    }
    for (final fn in [
      () => s.data,
      () => s.uri,
      () => s.path,
      () => s.id,
      () => s.title,
    ]) {
      try {
        final v = fn();
        if (v != null) return v.toString();
      } catch (_) {}
    }

    return s.toString();
  }

  String _title(dynamic s) {
    if (s is Map) return (s['title'] ?? s['name'] ?? 'Sin título').toString();
    try {
      return (s.title ?? s.name ?? 'Sin título').toString();
    } catch (_) {
      return s.toString();
    }
  }

  Future<void> _saveDisk() async {
    final prefs = await SharedPreferences.getInstance();
    final data = currentLists
        .map(
          (p) => {'name': p.name, 'songs': p.songs.map(_songId).toList()},
        )
        .toList();
    await prefs.setString(_key, jsonEncode(data));
  }

  Future<void> _loadSaved() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);

    if (raw == null || !mounted) return;

    final List decoded = jsonDecode(raw);
    final byId = {for (final s in widget.deviceSongs) _songId(s): s};

    setState(() {
      currentLists = decoded
          .map(
            (item) => PlaylistItem(
              name: item['name'].toString(),
              songs: [
                for (final id in (item['songs'] as List))
                  if (byId.containsKey(id.toString())) byId[id.toString()],
              ],
            ),
          )
          .toList();
      if (currentLists.isEmpty) {
        currentLists.add(PlaylistItem(name: 'Favoritos'));
      }
    });
  }

  void _addList() {
    final n = _ctrl.text.trim();

    if (n.isNotEmpty) {
      setState(() {
        currentLists.add(PlaylistItem(name: n));
        _ctrl.clear();
        _creating = false;
      });
      _saveDisk();
    }
  }

  Widget _card({
    required String title,
    required String sub,
    required IconData icon,
    required VoidCallback onTap,
    required bool esClaro,
  }) {
    final colorTitulo = esClaro ? negro : blanco;
    final colorSub = esClaro ? negro.withValues(alpha: 0.75) : blanco.withValues(alpha: 0.8);

    return Container(
      margin: const EdgeInsets.only(bottom: 12, left: 5, right: 5),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: esClaro
              ? [
                  blanco.withValues(alpha: 0.55),
                  moradoClr.withValues(alpha: 0.32),
                ]
              : [transpP, transpL],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border(
          bottom: BorderSide(
            color: esClaro ? rosaOsc.withValues(alpha: 0.3) : negro,
            width: 5,
          ),
        ),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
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
            child: Icon(icon, size: 30, color: esClaro ? blanco : rosa),
          ),
          title: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: txtStyle(size: 16, color: colorTitulo),
          ),
          subtitle: Text(
            sub,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: txtStyle(size: 14, weight: regular, color: colorSub),
          ),
          onTap: onTap,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return ValueListenableBuilder<bool>(
      valueListenable: esModoOscuroNotifier,
      builder: (context, esOscuro, _) {
        final esClaro = !esOscuro;
        final colorTitulo = esClaro ? negro : blanco;
        final colorSub = esClaro ? negro.withValues(alpha: 0.75) : blanco.withValues(alpha: 0.8);

        if (_selected != null) {
          final p = _selected!;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => setState(() {
                      _selected = null;
                      _picking = false;
                    }),
                    icon: Icon(Icons.arrow_back, color: rosaOsc),
                  ),
                  Expanded(
                    child: Text(
                      p.name,
                      style: txtStyle(size: 20, color: colorTitulo),
                    ),
                  ),
                  TextButton(
                    onPressed: () => setState(() => _picking = !_picking),
                    child: Text(
                      _picking ? 'Listo' : '+ Agregar',
                      style: txtStyle(size: 15, color: rosaOsc),
                    ),
                  ),
                ],
              ),
              if (_picking)
                for (final s in widget.deviceSongs)
                  _card(
                    esClaro: esClaro,
                    title: _title(s),
                    sub: p.songs.contains(s)
                        ? 'En la lista (toca para quitar)'
                        : 'Toca para agregar',
                    icon: p.songs.contains(s) ? Icons.check : Icons.add,
                    onTap: () {
                      setState(
                        () => p.songs.contains(s)
                            ? p.songs.remove(s)
                            : p.songs.add(s),
                      );
                      _saveDisk();
                    },
                  ),
              if (!_picking && p.songs.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: Center(
                    child: Text(
                      'Playlist vacía',
                      style: txtStyle(size: 16, weight: regular, color: colorSub),
                    ),
                  ),
                ),
              if (!_picking)
                for (final s in p.songs)
                  _card(
                    esClaro: esClaro,
                    title: _title(s),
                    sub: 'Reproducir',
                    icon: Icons.play_arrow_rounded,
                    onTap: () async {
                      ListasScreen.activeQueue = List.from(p.songs);
                      ListasScreen.activeSourceName = p.name;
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
                      widget.onPlaySong?.call(s, ListasScreen.activeQueue, p.name);
                    },
                  ),
            ],
          );
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (final p in currentLists)
              _card(
                esClaro: esClaro,
                title: p.name,
                sub: '${p.songs.length} canciones',
                icon: p.name == 'Favoritos' ? Icons.favorite : Icons.queue_music,
                onTap: () => setState(() => _selected = p),
              ),
            _card(
              esClaro: esClaro,
              title: 'Agregar playlist',
              sub: 'Crear nueva lista',
              icon: Icons.add,
              onTap: () => setState(() => _creating = !_creating),
            ),
            if (_creating)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 5),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: esClaro
                        ? [
                            blanco.withValues(alpha: 0.55),
                            moradoClr.withValues(alpha: 0.32),
                          ]
                        : [transpP, transpL],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border(
                    bottom: BorderSide(
                      color: esClaro ? rosaOsc.withValues(alpha: 0.3) : negro,
                      width: 5,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _ctrl,
                        style: txtStyle(size: 15, color: colorTitulo),
                        decoration: InputDecoration(
                          hintText: 'Nombre de la playlist...',
                          hintStyle: txtStyle(
                            size: 14,
                            weight: regular,
                            color: colorSub,
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: _addList,
                      child: Text(
                        'Crear',
                        style: txtStyle(size: 15, color: rosaOsc),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}