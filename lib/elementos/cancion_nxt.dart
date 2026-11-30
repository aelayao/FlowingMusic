
import 'package:flowing_music/elementos/texto.dart';
import 'package:flowing_music/reproductor/canciones_model.dart';
import 'package:material_ui/material_ui.dart';

import '../temas/colores.dart';

class SongNxt extends StatelessWidget {
  final Cancion? sigCancion;
  //final bool isPlaying;
  final VoidCallback? onTap;

  const SongNxt({
    super.key,
    required this.sigCancion,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final titulo =
        sigCancion?.title ?? 'Fin de la lista de reproducción.';

    final c = Theme.of(context).colorScheme;
    final oscuro =
        Theme.of(context).brightness == Brightness.dark;

    final coloresFondo = oscuro
        ? [
            aj.withValues(alpha: 0.85),
            ply2.withValues(alpha: 0.90),
            fondoM.withValues(alpha: 0.95),
          ]
        : [
            azul.withValues(alpha: 0.85),
            rosa.withValues(alpha: 0.85),
          ];

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: sigCancion != null ? onTap : null,
        child: Container(
          margin: const EdgeInsets.only(left: 5, right: 5),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: coloresFondo,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border(
              bottom: BorderSide(
                color: negro.withValues(alpha: 0.95),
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
                    colors: [rosaOsc, rosaClr],
                  ),
                ),
                child: Icon(
                  Icons.star_outline_rounded,
                  size: 40,
                  color: rosa,
                ),
              ),
              subtitle: Text(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                titulo,
                style: txtStyle(
                  size: 16,
                  color: c.onSurface.withValues(alpha: 0.75),
                ),
              ),
              title: Text(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                "Siguiente canción...",
                style: txtStyle(
                  size: 13,
                  color: c.onSurface.withValues(alpha: 0.60),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
