import 'dart:developer';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum AudioStatus { idle, loading, playing, paused, completed, error }

class AudioState {
  final AudioStatus status;
  final Duration position;
  final Duration duration;
  final String? audioUrl;
  final String? errorMessage;

  const AudioState({
    this.status = AudioStatus.idle,
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.audioUrl,
    this.errorMessage,
  });

  AudioState copyWith({
    AudioStatus? status,
    Duration? position,
    Duration? duration,
    String? audioUrl,
    String? errorMessage,
  }) {
    return AudioState(
      status: status ?? this.status,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      audioUrl: audioUrl ?? this.audioUrl,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  bool get isPlaying => status == AudioStatus.playing;
  bool get isPaused => status == AudioStatus.paused;
  bool get isActive => isPlaying || isPaused;
  bool get isLoading => status == AudioStatus.loading;
}

class AudioCubit extends Cubit<AudioState> {
  static AudioCubit? _instance;
  static AudioPlayer? _player;

  AudioCubit._internal() : super(const AudioState());

  factory AudioCubit() {
    _instance ??= AudioCubit._internal();
    return _instance!;
  }

  AudioPlayer get player {
    _player ??= AudioPlayer();
    return _player!;
  }

  void initialize() {
    player.onPlayerStateChanged.listen((playerState) {
      if (!isClosed) {
        switch (playerState) {
          case PlayerState.playing:
            emit(state.copyWith(status: AudioStatus.playing));
            break;
          case PlayerState.paused:
            emit(state.copyWith(status: AudioStatus.paused));
            break;
          case PlayerState.stopped:
            emit(state.copyWith(status: AudioStatus.idle, position: Duration.zero));
            break;
          case PlayerState.completed:
            emit(state.copyWith(
              status: AudioStatus.completed,
              position: Duration.zero,
            ));
            break;
          case PlayerState.disposed:
            emit(const AudioState());
            break;
        }
      }
    });

    player.onDurationChanged.listen((duration) {
      if (!isClosed) {
        emit(state.copyWith(duration: duration));
      }
    });

    player.onPositionChanged.listen((position) {
      if (!isClosed) {
        emit(state.copyWith(position: position));
      }
    });
  }

  Future<void> play(String url) async {
    try {
      if (state.audioUrl != url) {
        await player.stop();
        emit(state.copyWith(
          status: AudioStatus.loading,
          audioUrl: url,
          position: Duration.zero,
        ));
        await player.play(UrlSource(url));
      } else if (state.isPaused) {
        emit(state.copyWith(status: AudioStatus.loading));
        await player.resume();
      } else if (state.isPlaying) {
        await player.pause();
      } else {
        emit(state.copyWith(status: AudioStatus.loading));
        await player.play(UrlSource(url));
      }
    } catch (e) {
      log('AudioCubit play error: $e');
      emit(state.copyWith(
        status: AudioStatus.error,
        errorMessage: 'حدث خطأ في تشغيل الصوت',
      ));
    }
  }

  Future<void> pause() async {
    await player.pause();
  }

  Future<void> resume() async {
    await player.resume();
  }

  Future<void> stop() async {
    await player.stop();
    emit(state.copyWith(
      status: AudioStatus.idle,
      position: Duration.zero,
    ));
  }

  Future<void> seek(Duration position) async {
    await player.seek(position);
  }

  Future<void> seekToPercent(double percent) async {
    final duration = state.duration;
    final position = Duration(milliseconds: (duration.inMilliseconds * percent).round());
    await seek(position);
  }

  String formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  double get progress {
    if (state.duration.inMilliseconds == 0) return 0;
    return state.position.inMilliseconds / state.duration.inMilliseconds;
  }

  @override
  Future<void> close() {
    _player?.dispose();
    _player = null;
    _instance = null;
    return super.close();
  }
}