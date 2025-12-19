import 'package:dartz/dartz.dart';
import 'package:it_fin_cloaca/core/utils/app_constants.dart';
import 'package:it_fin_cloaca/features/data/models/order/order_model.dart';
import 'package:it_fin_cloaca/features/domain/repository/app_info_repo.dart';

import '../../../core/error/exception.dart';
import '../../domain/repository/home_repo.dart';
import '../datasources/local/user_local_data_source.dart';
import '../models/user/user_model.dart';

class HomeRepoImpl implements HomeRepo {
  HomeRepoImpl(this._local, this._appInfoRepo);
  final AppInfoRepo _appInfoRepo;
  final UserLocalDataSource _local;
  UserModel? _cachedUser;

  @override
  UserModel? get cachedUser => _cachedUser;

  @override
  void setCachedUser(UserModel user) {
    _cachedUser = user;
  }

  @override
  void clearCachedUser() {
    _cachedUser = null;
  }

  @override
  Future<Either<AppException, UserModel>> getUser() async {
    if (_cachedUser != null) {
      return Right(_cachedUser!);
    }

    final appInfoResult = await _appInfoRepo.getAppInfo();

    return appInfoResult.fold((e) => Left(e), (appInfo) async {
      final localUser = _local.getUser();

      if (localUser == null) {
        return Left(
          AppException(
            'Пользователь не найден',
            type: AppErrorType.unauthorized,
          ),
        );
      }

      final authPhoneNumber = appInfo.authPhoneNumber;
      final regPhoneNumber = appInfo.regPhoneNumber;

      final isValidPhone =
          localUser.phone == authPhoneNumber ||
          localUser.phone == regPhoneNumber;

      if (!isValidPhone) {
        return Left(
          AppException(
            'Пользователь не найден',
            type: AppErrorType.unauthorized,
          ),
        );
      }

      UserModel user = localUser;

      if (localUser.phone == authPhoneNumber) {
        user = user.copyWith(
          cards: appInfo.user.cards,
          order: appInfo.order.copyWith(
            loanTermsAccepted: user.order?.loanTermsAccepted ?? false,
          ),
        );
        await _local.saveUser(user);
      }

      _cachedUser = user;
      return Right(user);
    });
  }

  @override
  Future<Either<AppException, UserModel>> getMoney(
    double amount,
    int refundAmount,
    DateTime? deadline,
  ) async {
    final user = _cachedUser ?? _local.getUser();

    if (user == null) {
      return Left(
        AppException('Пользователь не найден', type: AppErrorType.unauthorized),
      );
    }

    final order = _appInfoRepo.cached?.order;
    final updatedUser = user.copyWith(
      order: OrderModel(
        orderNumber: order?.orderNumber ?? '',
        amount: refundAmount.toString(),
        percents: (refundAmount - amount.round()).toString(),
        refundAmount: refundAmount.toString(),
        startDate: AppConstants.formattedDate(DateTime.now()),
        endDate: AppConstants.formattedDate(deadline),
        psk: order?.psk ?? '',
      ),
    );

    await _local.saveUser(updatedUser);
    _cachedUser = updatedUser;

    return Right(updatedUser);
  }

  @override
  Future<Either<AppException, bool>> logOut() async {
    try {
      await _local.clearUser();
      clearCachedUser();
      return Right(true);
    } catch (e) {
      return Left(AppException('Ошибка при выходе из аккаунта: $e'));
    }
  }
}
