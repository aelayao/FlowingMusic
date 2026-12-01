import 'dart:typed_data';

import 'package:flowing_music/elementos/cancion_nxt.dart';
import 'package:flowing_music/elementos/fondo_claro.dart';
import 'package:flowing_music/elementos/texto.dart';
import 'package:flowing_music/reproductor/canciones_model.dart';
import 'package:flowing_music/reproductor/service_musica.dart';
import 'package:flowing_music/temas/tema_osc.dart';
import 'package:flowing_music/ventanas/home.dart';
import 'package:just_audio/just_audio.dart';
import 'package:material_ui/material_ui.dart';

import '../temas/colores.dart';
import 'listas_reproductor.dart';

class Reproductor extends StatefulWidget {
  const Reproductor({super.key});

  @override
  State<Reproductor> createState() => _ReproductorState();
}

class _ReproductorState extends State<Reproductor> {
  final ServiceMusica _serviceMusica = ServiceMusica();

  Widget _buildBackground(bool esClaro) {
    return Positioned.fill(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/ply_bg.png', fit: BoxFit.cover),
          if (esClaro) const FondoClaroPastel(variante: 2),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Cancion?>(
      valueListenable: cancionActualNotifier,
      builder: (context, _, __) {
        final cancionAct = _serviceMusica.cancionAct;
        final sigCancion = _serviceMusica.sigCancion;
        final Uint8List? portada = _serviceMusica.getArtwork(cancionAct);

        return ValueListenableBuilder<bool>(
          valueListenable: esModoOscuroNotifier,
          builder: (context, esOscuro, _) {
            final esClaro = !esOscuro;
            final textoPrincipal = esClaro ? negro : blanco;
            final textoSecundario = esClaro ? negro.withOpacity(0.75) : blanco;
            final colorControles = esClaro ? negro : blanco;
            final colorAcento = esClaro ? rosaOsc : rosaClr;

            if (cancionAct == null) {
              return Scaffold(
                extendBodyBehindAppBar: true,
                appBar: AppBar(
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  iconTheme: IconThemeData(color: colorControles),
                ),
                body: Stack(
                  fit: StackFit.expand,
                  children: [
                    _buildBackground(esClaro),
                    Center(
                      child: Text(
                        'No se esta reproduciendo ninguna canción.',
                        style: txtStyle(color: textoPrincipal),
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
                    color: esClaro ? rosaOsc.withOpacity(0.45) : moradoP,
                    width: 5,
                  ),
                ),
                leading: IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  },
                  icon: Icon(Icons.arrow_back, color: colorControles),
                ),
              ),
              body: Stack(
                fit: StackFit.expand,
                children: [
                  _buildBackground(esClaro),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 6,
                      ),
                      child: Column(
                        children: [
                          const Spacer(),
                          Container(
                            width: 210,
                            height: 210,
                            decoration: BoxDecoration(
                              color: esClaro
                                  ? moradoClr.withOpacity(0.32)
                                  : moradoMed,
                              boxShadow: esClaro
                                  ? [
                                      BoxShadow(
                                        color: rosaOsc.withOpacity(0.14),
                                        blurRadius: 24,
                                        offset: const Offset(0, 0),
                                      ),
                                    ]
                                  : [
                                      BoxShadow(
                                        color: moradoMed,
                                        blurRadius: 40,
                                        offset: const Offset(0, 0),
                                      ),
                                    ],
                            ),
                            child: Center(
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Container(
                                    width: 185,
                                    height: 185,
                                    decoration: const BoxDecoration(
                                      color: negro,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  Container(
                                    width: 112,
                                    height: 112,
                                    clipBehavior: Clip.antiAlias,
                                    decoration: BoxDecoration(
                                      color: rosaOsc,
                                      shape: BoxShape.circle,
                                    ),
                                    child: portada != null && portada.isNotEmpty
                                        ? Image.memory(
                                            portada,
                                            fit: BoxFit.cover,
                                            errorBuilder: (_, __, ___) => Icon(
                                              Icons.circle,
                                              size: 25,
                                              color: rosaClr,
                                            ),
                                          )
                                        : Center(
                                            child: Icon(
                                              Icons.circle,
                                              size: 25,
                                              color: rosaClr,
                                            ),
                                          ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            cancionAct.title,
                            textAlign: TextAlign.center,
                            style: txtStyle(
                              size: 20,
                              weight: bold,
                              fam: russo,
                              color: textoPrincipal,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            cancionAct.artist,
                            textAlign: TextAlign.center,
                            style: txtStyle(
                              size: 17,
                              weight: regular,
                              color: textoSecundario,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          StreamBuilder<Duration>(
                            stream: _serviceMusica.audioPlayer.positionStream,
                            builder: (context, snapshot) {
                              final position = snapshot.data ?? Duration.zero;
                              final duration =
                                  _serviceMusica.audioPlayer.duration ??
                                  Duration.zero;
                              final maxMs = duration.inMilliseconds > 0
                                  ? duration.inMilliseconds.toDouble()
                                  : 1.0;
                              final currentMs = position.inMilliseconds
                                  .toDouble()
                                  .clamp(0.0, maxMs);

                              return Column(
                                children: [
                                  Slider(
                                    value: currentMs,
                                    max: maxMs,
                                    onChanged: (value) {
                                      _serviceMusica.audioPlayer.seek(
                                        Duration(milliseconds: value.toInt()),
                                      );
                                    },
                                    activeColor: colorAcento,
                                    inactiveColor: esClaro
                                        ? moradoMed.withOpacity(0.28)
                                        : negro,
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
                                            size: 14,
                                            color: textoPrincipal,
                                          ),
                                        ),
                                        Text(
                                          _formatoDuracion(duration),
                                          style: txtStyle(
                                            weight: bold,
                                            size: 14,
                                            color: textoPrincipal,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                          const SizedBox(height: 4),
                          ValueListenableBuilder<bool>(
                            valueListenable: reproduccionAleatoriaNotifier,
                            builder: (context, aleatoria, _) {
                              return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  IconButton(
                                    onPressed: () async {
                                      await _serviceMusica.setAleatoria(
                                        !aleatoria,
                                      );
                                      setState(() {});
                                    },
                                    icon: Icon(
                                      Icons.shuffle,
                                      size: 24,
                                      color: aleatoria
                                          ? rosaOsc
                                          : colorControles.withOpacity(0.75),
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () async {
                                      await _serviceMusica.prev();
                                      setState(() {});
                                    },
                                    icon: Icon(
                                      Icons.skip_previous,
                                      size: 38,
                                      color: colorControles,
                                    ),
                                  ),
                                  StreamBuilder<PlayerState>(
                                    stream: _serviceMusica
                                        .audioPlayer
                                        .playerStateStream,
                                    builder: (context, snapshot) {
                                      final playerState = snapshot.data;
                                      final playing = playerState?.playing;
                                      final processingState =
                                          playerState?.processingState;
                                      if (processingState ==
                                              ProcessingState.loading ||
                                          processingState ==
                                              ProcessingState.buffering) {
                                        return Container(
                                          margin: const EdgeInsets.all(6),
                                          width: 54,
                                          height: 54,
                                          child: CircularProgressIndicator(
                                            color: esClaro ? rosaOsc : azul,
                                          ),
                                        );
                                      } else {
                                        return Container(
                                          margin: const EdgeInsets.all(4),
                                          width: 58,
                                          height: 58,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: colorControles,
                                              width: 2,
                                            ),
                                          ),
                                          child: IconButton(
                                            onPressed: () async {
                                              await _serviceMusica.pause();
                                              setState(() {});
                                            },
                                            icon: Icon(
                                              playing == true
                                                  ? Icons.pause
                                                  : Icons.play_arrow,
                                              size: 42,
                                              color: colorControles,
                                            ),
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                  IconButton(
                                    onPressed: () async {
                                      await _serviceMusica.next();
                                      setState(() {});
                                    },
                                    icon: Icon(
                                      Icons.skip_next,
                                      size: 38,
                                      color: colorControles,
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
                                    },
                                    icon: Icon(
                                      Icons.list,
                                      size: 24,
                                      color: colorControles,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                          const Spacer(),
                          SongNxt(
                            sigCancion: sigCancion,
                            onTap: () async {
                              await _serviceMusica.next();
                              setState(() {});
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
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