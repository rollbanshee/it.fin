part of 'timer_cubit.dart';

@freezed
abstract class TimerState with _$TimerState {
  const TimerState._();
  const factory TimerState({
    @Default(30) int duration,
    @Default(false) bool isRunning,
    @Default(false) bool startedOnce,
  }) = _TimerState;
  String get formattedText {
    final seconds = duration % 60;
    final padded = seconds.toString().padLeft(2, '0');

    if (isRunning) {
      return '00:$padded до возможности\nповторной отправки кода';
    }

    if (!startedOnce) {
      return 'Отправить код';
    }

    return 'Отправить код повторно';
  }
}
