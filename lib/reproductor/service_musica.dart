import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:audio_metadata_reader/audio_metadata_reader.dart';
import 'package:just_audio/just_audio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as path;
import 'package:shared_preferences/shared_preferences.dart';

import 'canciones_model.dart';

final ValueNotifier<bool> reproduccionAleatoriaNotifier =
    ValueNotifier<bool>(false);

final ValueNotifier<Cancion?> cancionActualNotifier =
    ValueNotifier<Cancion?>(null);

class ServiceMusica {
  static final ServiceMusica _instance = ServiceMusica._internal();

  factory ServiceMusica() => _instance;
  ServiceMusica._internal() {
    _iniciarEscuchaCompletado();
  }

  static const String _keyAleatoria = 'flowing_music_aleatoria';

  final AudioPlayer _audioPlayer = AudioPlayer();
  final Random _random = Random();
  StreamSubscription<ProcessingState>? _processingSub;
  List<Cancion> _canciones = [];
  List<Cancion> _ordenOriginal = [];
  int _currentIndex = -1;
  bool _cambiandoAutomaticamente = false;

  AudioPlayer get audioPlayer => _audioPlayer;
  List<Cancion> get songs => _canciones;
  int get currentIndex => _currentIndex;
  Cancion? get cancionAct =>
      (_currentIndex >= 0 && _currentIndex < _canciones.length)
      ? _canciones[_currentIndex]
      : null;

  Cancion? get sigCancion {
    if (_canciones.isEmpty || _currentIndex < 0) return null;
    final nxtIndex = (_currentIndex + 1) % _canciones.length;
    return _canciones[nxtIndex];
  }

  void _iniciarEscuchaCompletado() {
    _processingSub?.cancel();
    _processingSub = _audioPlayer.processingStateStream.listen((state) async {
      if (state == ProcessingState.completed && !_cambiandoAutomaticamente) {
        _cambiandoAutomaticamente = true;
        try {
          await next();
        } finally {
          _cambiandoAutomaticamente = false;
        }
      }
    });
  }

  Future<void> cargarPreferencias() async {
    final prefs = await SharedPreferences.getInstance();
    final activa = prefs.getBool(_keyAleatoria) ?? false;
    reproduccionAleatoriaNotifier.value = activa;
    if (activa && _canciones.isNotEmpty) {
      shuffle();
    }
  }

  Future<void> setAleatoria(bool activa) async {
    reproduccionAleatoriaNotifier.value = activa;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyAleatoria, activa);
    if (activa) {
      shuffle();
    } else {
      restaurarOrden();
    }
  }

  // Cargar las canciones al servicio
  Future<List<Cancion>> scanCancion() async {
    _canciones.clear();
    _ordenOriginal.clear();

    try {
      final allDir = await _getAllDir();

      for (String dirPath in allDir) {
        await _scanDirR(dirPath);
      }

      _canciones = _rDupli(_canciones);
      _canciones.sort(
        (a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()),
      );
      _ordenOriginal = List<Cancion>.from(_canciones);

      if (reproduccionAleatoriaNotifier.value && _canciones.isNotEmpty) {
        shuffle();
      }
    } catch (e) {
      print("Error al buscar las canciones: $e");
    }

    return _canciones;
  }

  Future<List<String>> _getAllDir() async {
    final usePaths = <String>[
      '/storage/emulated/0/Music',
      '/storage/emulated/0/Download',
      '/storage/emulated/0/Media',
      '/storage/emulated/0/Audio',
    ];

    List<String> existDirs = [];
    for (String dir in usePaths) {
      try {
        final directory = Directory(dir);
        if (await directory.exists()) {
          existDirs.add(dir);
        }
      } catch (e) {
        print("Error revisando el directorio $dir: $e");
        continue;
      }
    }
    return existDirs;
  }

  Future<void> _scanDirR(String dirPath) async {
    try {
      final directory = Directory(dirPath);

      await for (FileSystemEntity entity in directory.list(
        recursive: true,
        followLinks: false,
      )) {
        if (entity is File && _isAudioFile(entity.path)) {
          try {
            final cancion = await _crearCancion(entity);
            if (cancion != null) {
              _canciones.add(cancion);
            }
          } catch (e) {
            print("Error leyendo archivo ${entity.path}: $e");
            continue;
          }
        }
      }
    } catch (e) {
      print("Error escaneando directorio $dirPath: $e");
    }
  }

  bool _isAudioFile(String filePath) {
    final extension = path.extension(filePath).toLowerCase();
    final audExtension = [
      '.mp3',
      '.wav',
      '.flac',
      '.aac',
      '.ogg',
      '.m4a',
      '.wma',
      '.opus',
      '.amr',
    ];
    return audExtension.contains(extension);
  }

  Future<Cancion?> _crearCancion(File file) async {
    try {
      final fileNom = path.basenameWithoutExtension(file.path);
      String title = fileNom;
      String artist = 'Artista Desconocido';
      String album = 'Album Desconocido';
      Duration duration = Duration.zero;
      if (fileNom.contains(' - ')) {
        final partes = fileNom.split(' - ');
        if (partes.length >= 2) {
          artist = partes[0].trim();
          title = partes.sublist(1).join(' - ').trim();
        }
      }

      final metadata = readMetadata(file, getImage: false);
      if (metadata.duration != null) {
        duration = metadata.duration!;
      }

      return Cancion(
        title: title,
        artist: artist,
        album: album,
        path: file.path,
        duration: duration,
      );
    } catch (e) {
      print("Error creando la cancion mediante el archivo ${file.path}: $e");
      return null;
    }
  }

  List<Cancion> _rDupli(List<Cancion> canciones) {
    final seen = <String>{};
    return canciones.where((cancion) {
      final key = '${cancion.title}-${cancion.artist}';
      return seen.add(key);
    }).toList();
  }

  Future<void> play(int index) async {
    if (index >= 0 && index < _canciones.length) {
      _currentIndex = index;
      cancionActualNotifier.value = _canciones[index];
      await _audioPlayer.setFilePath(_canciones[index].path);
      await _audioPlayer.play();
    }
  }

  Future<void> pause() async {
    if (_audioPlayer.playing) {
      await _audioPlayer.pause();
    } else {
      await _audioPlayer.play();
    }
  }

  Future<void> stop() async {
    await _audioPlayer.stop();
  }

  int _indiceAleatorio() {
    if (_canciones.length <= 1) return 0;
    int siguiente = _random.nextInt(_canciones.length);
    if (siguiente == _currentIndex) {
      siguiente = (siguiente + 1) % _canciones.length;
    }
    return siguiente;
  }

  Future<void> next() async {
    if (_canciones.isEmpty) return;

    if (reproduccionAleatoriaNotifier.value) {
      await play(_indiceAleatorio());
      return;
    }

    if (_currentIndex < _canciones.length - 1) {
      await play(_currentIndex + 1);
    } else {
      await play(0);
    }
  }

  Future<void> prev() async {
    if (_canciones.isEmpty) return;

    if (reproduccionAleatoriaNotifier.value) {
      await play(_indiceAleatorio());
      return;
    }

    if (_currentIndex > 0) {
      await play(_currentIndex - 1);
    } else {
      await play(_canciones.length - 1);
    }
  }

  Future<void> timeline(Duration position) async {
    await _audioPlayer.seek(position);
  }

  void shuffle() {
    if (_canciones.length > 1 &&
        _currentIndex >= 0 &&
        _currentIndex < _canciones.length) {
      final cancionAct = _canciones[_currentIndex];
      _canciones.shuffle();

      final newIdx = _canciones.indexOf(cancionAct);
      if (newIdx != -1 && newIdx != _currentIndex) {
        final temp = _canciones[_currentIndex];
        _canciones[_currentIndex] = cancionAct;
        _canciones[newIdx] = temp;
      }
    }
  }

  void restaurarOrden() {
    if (_ordenOriginal.isEmpty) return;
    final actual = cancionAct;
    _canciones = List<Cancion>.from(_ordenOriginal);
    if (actual != null) {
      final idx = _canciones.indexOf(actual);
      if (idx != -1) _currentIndex = idx;
    }
  }

  Uint8List? getArtwork(Cancion? cancion) {
    if (cancion == null) return null;
    try {
      final metadata = readMetadata(File(cancion.path), getImage: true);
      if (metadata.pictures.isNotEmpty) {
        return metadata.pictures.first.bytes;
      }
    } catch (e) {
      print("Error leyendo portada de ${cancion.path}: $e");
    }
    return null;
  }

  void dispose() {
    _processingSub?.cancel();
    _audioPlayer.dispose();
    _canciones.clear();
    _ordenOriginal.clear();
    _currentIndex = -1;
    cancionActualNotifier.value = null;
  }
}