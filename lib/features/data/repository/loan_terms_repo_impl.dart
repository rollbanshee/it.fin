import 'package:dartz/dartz.dart';
import 'package:it_fin_cloaca/core/repo/base_repo.dart';
import 'package:it_fin_cloaca/features/domain/repository/app_info_repo.dart';

import '../../../core/error/app_exception.dart';
import '../../domain/repository/loan_terms_repo.dart';
import '../datasources/local/user_local_data_source.dart';

class LoanTermsRepoImpl with BaseRepo implements LoanTermsRepo {
  LoanTermsRepoImpl(this._appInfoRepo, this._localUser);
  final UserLocalDataSource _localUser;
  final AppInfoRepo _appInfoRepo;

  @override
  Future<Either<AppException, bool>> getLoanTermsAccepted() async {
    return guard(() async {
      final localUser = _localUser.getUser();

      if (localUser != null && localUser.isActiveLocal) {
        return localUser.order.loanTermsAccepted;
      }

      final loanTermsAccepted =
          _appInfoRepo.cached?.user.order.loanTermsAccepted ?? false;

      return loanTermsAccepted;
    });
  }

  @override
  Future<Either<AppException, bool>> setLoanTermsAccepted() async {
    return guardEither(() async {
      final localUser = _localUser.getUser();

      if (localUser != null && localUser.isActiveLocal) {
        final updatedOrder = localUser.order.copyWith(loanTermsAccepted: true);
        final updatedUser = localUser.copyWith(order: updatedOrder);
        await _localUser.saveUser(updatedUser);
        return Right(true);
      }

      final cached = _appInfoRepo.cached;
      if (cached == null) {
        return Left(AppException('AppInfo не загружен'));
      }

      final appInfoUser = cached.user;
      final appInfoUserOrder = appInfoUser.order;
      final updatedAppInfo = cached.copyWith(
        user: appInfoUser.copyWith(
          order: appInfoUserOrder.copyWith(loanTermsAccepted: true),
        ),
      );
      await _appInfoRepo.postAppInfo(updatedAppInfo);
      return Right(true);
    });
  }
}
