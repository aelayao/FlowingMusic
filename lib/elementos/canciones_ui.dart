
import 'package:flowing_music/elementos/texto.dart';
import 'package:flowing_music/reproductor/canciones_model.dart';
<<<<<<< HEAD
import 'package:flowing_music/temas/tema_osc.dart';
=======
import 'package:flowing_music/temas/colores.dart';
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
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
<<<<<<< HEAD
    return ValueListenableBuilder<bool>(
      valueListenable: esModoOscuroNotifier,
      builder: (context, esOscuro, _) {
        final esClaro = !esOscuro;
        final textoNormal = esClaro ? negro : blanco;
        final textoSecundario =
            esClaro ? negro.withOpacity(0.75) : blanco.withOpacity(0.8);
        final colorActivo = esClaro ? rosaOsc : rosaClr;

        return Container(
          margin: const EdgeInsets.only(bottom: 12, left: 5, right: 5),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: esClaro
                  ? [
                      blanco.withOpacity(0.38),
                      moradoClr.withOpacity(0.26),
                    ]
                  : [transpP, transpL],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border(
              bottom: BorderSide(
                color: esClaro ? rosaOsc.withOpacity(0.22) : negro,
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
                    colors: isPlaying ? [rosaOsc, rosaClr] : [rosaClr, rosaOsc],
                  ),
                ),
                child: Icon(
                  isPlaying ? Icons.star_rounded : Icons.star_outline_rounded,
                  size: 40,
                  color: isPlaying ? rosa : (esClaro ? blanco : rosaClr),
                ),
              ),
              title: Text(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                cancion.title,
                style: isPlaying
                    ? txtStyle(size: 16, color: colorActivo)
                    : txtStyle(size: 16, color: textoNormal),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    cancion.artist,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: txtStyle(
                        size: 14, weight: regular, color: textoSecundario),
                  ),
                ],
              ),
              trailing: cancion.duration.inSeconds > 0
                  ? Text(
                      _formatoDuracion(cancion.duration),
                      style: txtStyle(size: 16, color: textoNormal),
                    )
                  : Text('--:--', style: txtStyle(size: 16, color: textoNormal)),
              onTap: onTap,
            ),
          ),
        );
      },
=======
    final colores = Theme.of(context).colorScheme;
    final esOscuro =
        Theme.of(context).brightness == Brightness.dark;

    final coloresFondo = esOscuro
        ? [
            fondoM.withValues(alpha: 0.90),
            ply2.withValues(alpha: 0.85),
          ]
        : [
            azul.withValues(alpha: 0.85),
            rosa.withValues(alpha: 0.85),
          ];

    return Container(
      margin: const EdgeInsets.only(
        bottom: 12,
        left: 5,
        right: 5,
      ),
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
            decoration: const BoxDecoration(
              color: rosaOsc,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: CustomPaint(
                size: Size(34, 34),
                painter: _EstrellaMaquetado(),
              ),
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
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
    );
  }

  String _formatoDuracion(Duration duration) {
    String dosDig(int n) => n.toString().padLeft(2, '0');

    final int minutes = duration.inMinutes.remainder(60);
    final String seconds =
        dosDig(duration.inSeconds.remainder(60));

    return '$minutes:$seconds';
  }
<<<<<<< HEAD
}
=======
}

class _EstrellaMaquetado extends CustomPainter {
  const _EstrellaMaquetado();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = rosaClr
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final cx = size.width / 2;
    final cy = size.height / 2;

    final path = Path()
      ..moveTo(cx, 0)
      ..cubicTo(cx + 3, cy - 5, cx + 5, cy - 3, size.width, cy)
      ..cubicTo(cx + 5, cy + 3, cx + 3, cy + 5, cx, size.height)
      ..cubicTo(cx - 3, cy + 5, cx - 5, cy + 3, 0, cy)
      ..cubicTo(cx - 5, cy - 3, cx - 3, cy - 5, cx, 0)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _EstrellaMaquetado oldDelegate) {
    return false;
  }
}
>>>>>>> 2320b46ee27bf471798e5abc2e6ba37fb8092d1f
