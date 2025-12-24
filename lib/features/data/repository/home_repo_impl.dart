import 'package:dartz/dartz.dart';
import 'package:it_fin_cloaca/core/repo/base_repo.dart';
import 'package:it_fin_cloaca/core/utils/app_constants.dart';
import 'package:it_fin_cloaca/features/data/models/card/card_model.dart';
import 'package:it_fin_cloaca/features/data/models/order/order_model.dart';
import 'package:it_fin_cloaca/features/domain/repository/app_info_repo.dart';

import '../../../core/error/app_exception.dart';
import '../../domain/repository/home_repo.dart';
import '../datasources/local/auth_local_data_source.dart';
import '../datasources/local/user_local_data_source.dart';
import '../models/user/user_model.dart';

class HomeRepoImpl with BaseRepo implements HomeRepo {
  HomeRepoImpl(this._appInfoRepo, this._localUser, this._localAuth);
  final AppInfoRepo _appInfoRepo;
  final UserLocalDataSource _localUser;
  final AuthLocalDataSource _localAuth;

  @override
  Future<Either<AppException, UserModel>> getUser() async {
    return guardEither(() async {
      final localUser = _localUser.getUser();

      if (localUser != null && localUser.isActiveLocal) {
        return Right(localUser);
      }

      final appInfoResult = await _appInfoRepo.getAppInfo();

      return appInfoResult.fold((e) => Left(e), (appInfo) async {
        return Right(appInfo.user);
      });
    });
  }

  @override
  Future<Either<AppException, UserModel>> getMoney(
    double amount,
    int refundAmount,
    DateTime? deadline,
  ) async {
    return guardEither(() async {
      final localUser = _localUser.getUser();

      if (localUser == null) {
        return Left(
          AppException(
            'Пользователь не найден',
            type: AppErrorType.unauthorized,
          ),
        );
      }

      final updatedUser = localUser.copyWith(
        order: OrderModel(
          orderNumber: AppConstants.generateOrderNumber(),
          amount: refundAmount.toString(),
          percents: (refundAmount - amount.round()).toString(),
          refundAmount: refundAmount.toString(),
          startDate: AppConstants.formattedDate(DateTime.now()),
          endDate: AppConstants.formattedDate(deadline),
        ),
      );

      await _localUser.saveUser(updatedUser);
      return Right(updatedUser);
    });
  }

  @override
  Future<Either<AppException, UserModel>> addCard(
    String cardNumber,
    String cardDate,
    String cardCVC,
  ) async {
    return guardEither(() async {
      final newCard = CardModel(
        number: cardNumber,
        endDate: cardDate,
        cvv: cardCVC,
      );

      final localUser = _localUser.getUser();
      if (localUser != null && localUser.isActiveLocal) {
        final updatedUser = localUser.copyWith(
          cards: [...localUser.cards, newCard],
        );
        await _localUser.saveUser(updatedUser);
        return Right(updatedUser);
      }

      final cached = _appInfoRepo.cached;
      if (cached == null) {
        return Left(AppException('AppInfo не загружен'));
      }

      final updatedAppInfo = cached.copyWith(
        user: cached.user.copyWith(cards: [...cached.user.cards, newCard]),
      );

      final result = await _appInfoRepo.postAppInfo(updatedAppInfo);
      return result.map((appInfo) => appInfo.user);
    });
  }

  @override
  Future<Either<AppException, bool>> logOut() async {
    return guard(() async {
      await _localAuth.clearToken();
      return true;
    });
  }

  @override
  Future<Either<AppException, bool>> deleteProfile() async {
    return guard(() async {
      await _localUser.clearUser();
      await _localAuth.clearToken();
      return true;
    });
  }
}
