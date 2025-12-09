// ignore_for_file: depend_on_referenced_packages

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'timer_state.dart';
part 'timer_cubit.freezed.dart';

class TimerCubit extends Cubit<TimerState> {
  TimerCubit() : super(TimerState());
  Timer? _timer;
  Future<void> start([int? initialDuration]) async {
    _timer?.cancel();
    int duration = initialDuration ?? 30;

    emit(TimerState(duration: duration, isRunning: true, startedOnce: true));

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      duration--;

      if (duration <= 0) {
        timer.cancel();
        emit(
          const TimerState(duration: 0, isRunning: false, startedOnce: true),
        );
      } else {
        emit(
          TimerState(duration: duration, isRunning: true, startedOnce: true),
        );
      }
    });
  }

  void stop([bool startedOnce = true]) {
    _timer?.cancel();
    emit(
      TimerState(
        duration: state.duration,
        isRunning: false,
        startedOnce: startedOnce,
      ),
    );
  }

  @override
  Future<void> close() {
    stop();
    return super.close();
  }
}
