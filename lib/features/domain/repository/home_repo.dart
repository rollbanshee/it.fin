import 'package:dartz/dartz.dart';
import 'package:it_fin_cloaca/features/data/models/user/user_model.dart';

import '../../../core/error/exception.dart';

abstract class HomeRepo {
  UserModel? get cachedUser;
  Future<Either<AppException, UserModel>> getUser();
  Future<Either<AppException, UserModel>> getMoney(
    double amount,
    int refundAmount,
    DateTime? deadline,
  );
  Future<Either<AppException, bool>> logOut();
  void setCachedUser(UserModel user);
  void clearCachedUser();
}
