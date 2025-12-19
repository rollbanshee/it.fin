part of 'splash_cubit.dart';

@freezed
class SplashState with _$SplashState {
  const factory SplashState.initial() = Initial;
  const factory SplashState.ready() = Ready;
  const factory SplashState.loading() = Loading;
  const factory SplashState.error(AppException error) = Error;
}
