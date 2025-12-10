part of 'profile_cubit.dart';

@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState({@Default(false) bool loading, UserEntity? user}) =
      _ProfileState;
}
