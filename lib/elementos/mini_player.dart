
import 'package:flowing_music/elementos/texto.dart';
<<<<<<< HEAD
//import 'package:flowing_music/reproductor/canciones_model.dart';
import 'package:flowing_music/reproductor/service_musica.dart';
import 'package:flowing_music/temas/tema_osc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:material_ui/material_ui.dart';

import '../temas/colores.dart';
=======
import 'package:just_audio/just_audio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flowing_music/reproductor/service_musica.dart';
import 'package:flowing_music/temas/colores.dart';
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f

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
    final oscuro =
        Theme.of(context).brightness == Brightness.dark;

    final cancionAct = _serviceMusica.cancionAct;

    if (cancionAct == null) {
      return const SizedBox.shrink();
    }

<<<<<<< HEAD
    return ValueListenableBuilder<bool>(
      valueListenable: esModoOscuroNotifier,
      builder: (context, esOscuro, _) {
        final esClaro = !esOscuro;

        return GestureDetector(
          onTap: widget.onTap,
          child: Container(
            padding: EdgeInsets.all(15),
            height: 120,
            //margin: EdgeInsets.all(16),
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
                  margin: EdgeInsets.fromLTRB(0, 0, 10, 0),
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
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        cancionAct.title,
                        style: txtStyle(
                          size: 16,
                          color: esClaro ? negro : rosaClr,
                        ),
                      ),
                    ],
                  ),
                ),
                StreamBuilder<PlayerState>(
                  stream: _serviceMusica.audioPlayer.playerStateStream,
                  builder: ((context, snapshot) {
                    final playerState = snapshot.data;
                    final playing = playerState?.playing ?? false;
                    final processingState = playerState?.processingState;
                    if (processingState == ProcessingState.loading ||
                        processingState == ProcessingState.buffering) {
                      return Container(
                        margin: EdgeInsets.all(8),
                        width: 40,
                        height: 40,
                        child: CircularProgressIndicator(
                          color: esClaro ? rosaOsc : azul,
                        ),
                      );
                    } else {
                      return IconButton(
                        icon: Icon(
                          playing == true ? Icons.pause : Icons.play_arrow,
                          color: esClaro ? negro : blanco,
                          size: 40,
                        ),
                        onPressed: () {
                          if (playing == true) {
                            _serviceMusica.audioPlayer.pause();
                          } else {
                            _serviceMusica.audioPlayer.play();
                          }
                          widget.pause();
                        },
                      );
                    }
                  }),
                ),
              ],
            ),
          ),
        );
      },
=======
    final coloresFondo = oscuro
        ? [moradoOsc, ply2, fondoM]
        : [rosaClr, rosa, blanco];

    final colorSuperior = oscuro ? moradoMed : rosaOsc;
    final colorControles = oscuro ? blanco : negro;

    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(15, 9, 15, 12),
        height: 120,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: coloresFondo,
          ),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(40),
            topRight: Radius.circular(40),
          ),
          border: Border(
            top: BorderSide(
              color: colorSuperior,
              width: 8,
            ),
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 75,
              height: 4,
              decoration: BoxDecoration(
                color: colorControles,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 19),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      cancionAct.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: txtStyle(
                        size: 16,
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface,
                      ),
                    ),
                  ),
                  StreamBuilder<PlayerState>(
                    stream: _serviceMusica
                        .audioPlayer.playerStateStream,
                    builder: (context, snapshot) {
                      final playerState = snapshot.data;
                      final playing =
                          playerState?.playing ?? false;

                      final processingState =
                          playerState?.processingState;

                      if (processingState ==
                              ProcessingState.loading ||
                          processingState ==
                              ProcessingState.buffering) {
                        return SizedBox(
                          width: 40,
                          height: 40,
                          child: CircularProgressIndicator(
                            color: colorControles,
                          ),
                        );
                      }

                      return IconButton(
                        icon: Icon(
                          playing
                              ? Icons.pause
                              : Icons.play_arrow,
                          color: colorControles,
                          size: 40,
                        ),
                        onPressed: widget.pause,
                      );
                    },
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.skip_next,
                      color: colorControles,
                      size: 30,
                    ),
                    onPressed: () async {
                      await _serviceMusica.next();

                      if (mounted) {
                        setState(() {});
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
    );
  }
}