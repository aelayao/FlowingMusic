
import 'package:material_ui/material_ui.dart';
import 'package:flowing_music/temas/control_tema.dart';

class AjustesScreen extends StatelessWidget {
  const AjustesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajustes del Reproductor'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: [
          ValueListenableBuilder<bool>(
            valueListenable: modoOscuroNotifier,
            builder: (context, modoOscuroActivo, child) {
              return SwitchListTile(
                title: const Text('Modo Oscuro'),
                subtitle: const Text(
                  'Activar o desactivar tema oscuro',
                ),
                value: modoOscuroActivo,
                onChanged: (bool val) {
                  modoOscuroNotifier.value = val;
                },
              );
            },
          ),
          SwitchListTile(
            title: const Text('Reproducción Aleatoria'),
            subtitle: const Text(
              'Reproducir canciones en orden aleatorio',
            ),
            value: false,
            onChanged: (bool val) {},
          ),
        ],
      ),
    );
  }
}
