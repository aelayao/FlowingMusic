
import 'dart:typed_data';

import 'package:flowing_music/elementos/texto.dart';
import 'package:just_audio/just_audio.dart';
import 'package:material_ui/material_ui.dart';

import 'listas_reproductor.dart';
import '../elementos/cancion_nxt.dart';
import '../reproductor/service_musica.dart';

class Reproductor extends StatefulWidget {
  const Reproductor({super.key});

  @override
  State<Reproductor> createState() => _ReproductorState();
}

class _ReproductorState extends State<Reproductor> {
  final ServiceMusica _serviceMusica = ServiceMusica();

  Widget _buildBackground() {
    final esOscuro =
        Theme.of(context).brightness == Brightness.dark;

    return Positioned.fill(
      child: Image.asset(
        esOscuro
            ? 'assets/ply_bg.png'
            : 'assets/ply_bg_claro.jpg',
        fit: BoxFit.cover,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    final cancionAct = _serviceMusica.cancionAct;
    final sigCancion = _serviceMusica.sigCancion;

    final Uint8List? portada =
        _serviceMusica.getArtwork(cancionAct);

    if (cancionAct == null) {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: Stack(
          fit: StackFit.expand,
          children: [
            _buildBackground(),
            Center(
              child: Text(
                'No se esta reproduciendo ninguna canción.',
                style: txtStyle(
                  color: colores.onSurface,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        shape: Border(
          top: BorderSide(
            color: colores.primary,
            width: 5,
          ),
        ),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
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
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  const Spacer(),

                  // Portada del álbum
                  Container(
                    width: 280,
                    height: 280,
                    decoration: BoxDecoration(
                      color: colores.primary,
                      boxShadow: [
                        BoxShadow(
                          color: colores.primary.withValues(
                            alpha: 0.7,
                          ),
                          blurRadius: 50,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 230,
                            height: 230,
                            decoration: const BoxDecoration(
                              color: Colors.black,
                              shape: BoxShape.circle,
                            ),
                          ),
                          Container(
                            width: 140,
                            height: 140,
                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(
                              color: colores.surface,
                              shape: BoxShape.circle,
                            ),
                            child: portada != null &&
                                    portada.isNotEmpty
                                ? Image.memory(
                                    portada,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) =>
                                        Icon(
                                      Icons.music_note,
                                      color: colores.primary,
                                    ),
                                  )
                                : Icon(
                                    Icons.music_note,
                                    color: colores.primary,
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 35),

                  // Información de la canción
                  Text(
                    cancionAct.title,
                    style: txtStyle(
                      size: 24,
                      weight: bold,
                      fam: russo,
                      color: colores.onSurface,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  Text(
                    cancionAct.artist,
                    style: txtStyle(
                      size: 20,
                      weight: regular,
                      color: colores.onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  // Barra de progreso
                  StreamBuilder<Duration>(
                    stream: _serviceMusica
                        .audioPlayer.positionStream,
                    builder: (context, snapshot) {
                      final position =
                          snapshot.data ?? Duration.zero;

                      final duration =
                          _serviceMusica.audioPlayer.duration ??
                              Duration.zero;

                      final maximo =
                          duration.inMilliseconds > 0
                              ? duration.inMilliseconds.toDouble()
                              : 1.0;

                      final valor = position.inMilliseconds
                          .toDouble()
                          .clamp(0.0, maximo);

                      return Column(
                        children: [
                          Slider(
                            value: valor,
                            max: maximo,
                            onChanged: (value) {
                              _serviceMusica.audioPlayer.seek(
                                Duration(
                                  milliseconds: value.toInt(),
                                ),
                              );
                            },
                            activeColor: colores.primary,
                            inactiveColor: colores.onSurface
                                .withValues(alpha: 0.30),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                            ),
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  _formatoDuracion(position),
                                  style: txtStyle(
                                    weight: bold,
                                    size: 16,
                                    color: colores.onSurface,
                                  ),
                                ),
                                Text(
                                  _formatoDuracion(duration),
                                  style: txtStyle(
                                    weight: bold,
                                    size: 16,
                                    color: colores.onSurface,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                  // Controles de reproducción
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceEvenly,
                    children: [
                      IconButton(
                        onPressed: () {
                          _serviceMusica.shuffle();
                          setState(() {});
                        },
                        icon: Icon(
                          Icons.shuffle,
                          size: 25,
                          color: colores.onSurface,
                        ),
                      ),

                      IconButton(
                        onPressed: () async {
                          await _serviceMusica.prev();

                          if (mounted) {
                            setState(() {});
                          }
                        },
                        icon: Icon(
                          Icons.skip_previous,
                          size: 45,
                          color: colores.onSurface,
                        ),
                      ),

                      // Botón reproducir / pausar
                      StreamBuilder<PlayerState>(
                        stream: _serviceMusica
                            .audioPlayer.playerStateStream,
                        builder: (context, snapshot) {
                          final estado = snapshot.data;
                          final playing =
                              estado?.playing ?? false;

                          final procesando =
                              estado?.processingState;

                          if (procesando ==
                                  ProcessingState.loading ||
                              procesando ==
                                  ProcessingState.buffering) {
                            return SizedBox(
                              width: 60,
                              height: 60,
                              child: CircularProgressIndicator(
                                color: colores.primary,
                              ),
                            );
                          }

                          return Container(
                            width: 70,
                            height: 70,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: colores.onSurface,
                                width: 2,
                              ),
                            ),
                            child: IconButton(
                              onPressed: () async {
                                await _serviceMusica.pause();
                              },
                              icon: Icon(
                                playing
                                    ? Icons.pause
                                    : Icons.play_arrow,
                                size: 52,
                                color: colores.onSurface,
                              ),
                            ),
                          );
                        },
                      ),

                      IconButton(
                        onPressed: () async {
                          await _serviceMusica.next();

                          if (mounted) {
                            setState(() {});
                          }
                        },
                        icon: Icon(
                          Icons.skip_next,
                          size: 45,
                          color: colores.onSurface,
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const ListasRepro(),
                            ),
                          );

                          _serviceMusica.shuffle();

                          setState(() {});
                        },
                        icon: Icon(
                          Icons.list,
                          size: 25,
                          color: colores.onSurface,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  // Siguiente canción
                  SongNxt(
                    sigCancion: sigCancion,
                    onTap: () async {
                      await _serviceMusica.next();

                      if (mounted) {
                        setState(() {});
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatoDuracion(Duration duration) {
    String dosDig(int n) =>
        n.toString().padLeft(2, '0');

    final minutes =
        dosDig(duration.inMinutes.remainder(60));

    final seconds =
        dosDig(duration.inSeconds.remainder(60));

    return '$minutes:$seconds';
  }
}
