
import 'package:flowing_music/elementos/texto.dart';
import 'package:just_audio/just_audio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flowing_music/reproductor/service_musica.dart';

class MiniPlyr extends StatefulWidget {
  final VoidCallback onTap;
  final VoidCallback pause;

  const MiniPlyr({super.key, required this.onTap, required this.pause});

  @override
  State<MiniPlyr> createState() => _MiniPlyrState();
}

class _MiniPlyrState extends State<MiniPlyr> {
  final ServiceMusica _serviceMusica = ServiceMusica();

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    final cancionAct = _serviceMusica.cancionAct;

    if (cancionAct == null) return const SizedBox.shrink();

    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        height: 120,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              colores.primary,
              colores.secondary.withValues(alpha: 0.65),
            ],
          ),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(40),
            topRight: Radius.circular(40),
          ),
          border: Border(
            top: BorderSide(color: colores.primary, width: 5),
          ),
        ),
        child: Row(
          children: [
            Container(
              height: 50,
              width: 50,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [colores.primary, colores.secondary],
                ),
              ),
              child: Icon(
                Icons.star_rounded,
                size: 40,
                color: colores.onPrimary,
              ),
            ),
            Expanded(
              child: Text(
                cancionAct.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: txtStyle(size: 16, color: colores.onSurface),
              ),
            ),
            StreamBuilder<PlayerState>(
              stream: _serviceMusica.audioPlayer.playerStateStream,
              builder: (context, snapshot) {
                final playerState = snapshot.data;
                final playing = playerState?.playing ?? false;
                final processingState = playerState?.processingState;

                if (processingState == ProcessingState.loading ||
                    processingState == ProcessingState.buffering) {
                  return SizedBox(
                    width: 40,
                    height: 40,
                    child: CircularProgressIndicator(
                      color: colores.onPrimary,
                    ),
                  );
                }

                return IconButton(
                  icon: Icon(
                    playing ? Icons.pause : Icons.play_arrow,
                    color: colores.onPrimary,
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
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
