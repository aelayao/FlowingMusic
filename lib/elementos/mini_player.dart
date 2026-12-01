import 'package:flowing_music/elementos/texto.dart';
import 'package:flowing_music/reproductor/canciones_model.dart';
import 'package:flowing_music/reproductor/service_musica.dart';
import 'package:flowing_music/temas/tema_osc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:material_ui/material_ui.dart';

import '../temas/colores.dart';

class MiniPlyr extends StatefulWidget {
  final VoidCallback onTap;
  final VoidCallback pause;

  const MiniPlyr({
    super.key,
    required this.onTap,
    required this.pause,
  });

  @override
  State<MiniPlyr> createState() => _MiniPlyrState();
}

class _MiniPlyrState extends State<MiniPlyr> {
  final ServiceMusica _serviceMusica = ServiceMusica();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Cancion?>(
      valueListenable: cancionActualNotifier,
      builder: (context, cancionNotifier, _) {
        return StreamBuilder<PlayerState>(
          stream: _serviceMusica.audioPlayer.playerStateStream,
          builder: (context, playerSnapshot) {
            final cancionAct = cancionNotifier ?? _serviceMusica.cancionAct;
            final state = playerSnapshot.data;
            final estaActivaReproduccion = state != null &&
                (state.playing ||
                    state.processingState == ProcessingState.loading ||
                    state.processingState == ProcessingState.buffering ||
                    state.processingState == ProcessingState.ready);

            if (cancionAct == null && !estaActivaReproduccion) {
              return const SizedBox.shrink();
            }

            return ValueListenableBuilder<bool>(
              valueListenable: esModoOscuroNotifier,
              builder: (context, esOscuro, _) {
                final esClaro = !esOscuro;
                final titulo = cancionAct?.title ?? 'Reproduciendo...';
                final playing = state?.playing ?? false;
                final processingState = state?.processingState;

                return GestureDetector(
                  onTap: widget.onTap,
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    height: 120,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: esClaro
                            ? [rosaClr, rosa.withOpacity(0.85)]
                            : [moradoOsc, transpMrep],
                      ),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40),
                      ),
                      border: Border(
                        top: BorderSide(
                          color: esClaro ? rosaOsc.withOpacity(0.55) : moradoP,
                          width: 5,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: 50,
                          width: 50,
                          margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [rosaClr, rosaOsc],
                            ),
                          ),
                          child: Icon(
                            Icons.star_rounded,
                            size: 40,
                            color: esClaro ? blanco : rosa,
                          ),
                        ),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                titulo,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: txtStyle(
                                  size: 16,
                                  color: esClaro ? negro : rosaClr,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (processingState == ProcessingState.loading ||
                            processingState == ProcessingState.buffering)
                          Container(
                            margin: const EdgeInsets.all(8),
                            width: 40,
                            height: 40,
                            child: CircularProgressIndicator(
                              color: esClaro ? rosaOsc : azul,
                            ),
                          )
                        else
                          IconButton(
                            icon: Icon(
                              playing ? Icons.pause : Icons.play_arrow,
                              color: esClaro ? negro : blanco,
                              size: 40,
                            ),
                            onPressed: () {
                              if (playing) {
                                _serviceMusica.audioPlayer.pause();
                              } else {
                                _serviceMusica.audioPlayer.play();
                              }
                              widget.pause();
                            },
                          ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}