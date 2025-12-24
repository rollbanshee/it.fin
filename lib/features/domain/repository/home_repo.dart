import 'package:dartz/dartz.dart';
import 'package:it_fin_cloaca/features/data/models/user/user_model.dart';

import '../../../core/error/app_exception.dart';

abstract class HomeRepo {
  Future<Either<AppException, UserModel>> getUser();
  Future<Either<AppException, UserModel>> getMoney(
    double amount,
    int refundAmount,
    DateTime? deadline,
  );
  Future<Either<AppException, UserModel>> addCard(
    String cardNumber,
    String cardDate,
    String cardCVC,
  );
  Future<Either<AppException, bool>> logOut();
  Future<Either<AppException, bool>> deleteProfile();
}
