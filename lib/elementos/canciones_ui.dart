
import 'package:flowing_music/elementos/texto.dart';
import 'package:flowing_music/reproductor/canciones_model.dart';
import 'package:material_ui/material_ui.dart';

class SongTile extends StatelessWidget {
  final Cancion cancion;
  final bool isPlaying;
  final VoidCallback? onTap;

  const SongTile({
    super.key,
    required this.cancion,
    required this.isPlaying,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colores = Theme.of(context).colorScheme;
    final esOscuro =
        Theme.of(context).brightness == Brightness.dark;

    final colorFondo = colores.surface.withValues(
      alpha: esOscuro ? 0.80 : 0.92,
    );

    final colorBorde = colores.primary.withValues(
      alpha: 0.65,
    );

    final colorIcono = isPlaying
        ? colores.secondary
        : colores.primary;

    return Container(
      margin: const EdgeInsets.only(
        bottom: 12,
        left: 5,
        right: 5,
      ),
      decoration: BoxDecoration(
        color: colorFondo,
        borderRadius: BorderRadius.circular(20),
        border: Border(
          bottom: BorderSide(
            color: colorBorde,
            width: 3,
          ),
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
                colors: [
                  colores.primary,
                  colores.secondary,
                ],
              ),
            ),
            child: Icon(
              isPlaying
                  ? Icons.star_rounded
                  : Icons.star_outline_rounded,
              size: 40,
              color: colores.onPrimary,
            ),
          ),
          title: Text(
            cancion.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: txtStyle(
              size: 16,
              color: isPlaying
                  ? colores.secondary
                  : colores.onSurface,
            ),
          ),
          subtitle: Text(
            cancion.artist,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: txtStyle(
              size: 14,
              weight: regular,
              color: colores.onSurface.withValues(
                alpha: 0.75,
              ),
            ),
          ),
          trailing: Text(
            cancion.duration.inSeconds > 0
                ? _formatoDuracion(cancion.duration)
                : '--:--',
            style: txtStyle(
              size: 16,
              color: colores.onSurface,
            ),
          ),
          onTap: onTap,
        ),
      ),
    );
  }

  String _formatoDuracion(Duration duration) {
    String dosDig(int n) => n.toString().padLeft(2, '0');

    final int minutes = duration.inMinutes.remainder(60);
    final String seconds =
        dosDig(duration.inSeconds.remainder(60));

    return '$minutes:$seconds';
  }
}
