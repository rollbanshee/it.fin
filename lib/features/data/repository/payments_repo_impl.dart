import 'package:dartz/dartz.dart';
import 'package:it_fin_cloaca/core/repo/base_repo.dart';
import 'package:it_fin_cloaca/features/data/datasources/local/user_local_data_source.dart';
import 'package:it_fin_cloaca/features/domain/repository/app_info_repo.dart';

import '../../../core/error/app_exception.dart';
import '../../domain/repository/payments_repo.dart';
import '../models/payment/payment_model.dart';

class PaymentsRepoImpl with BaseRepo implements PaymentsRepo {
  PaymentsRepoImpl(this._localUser, this._appInfoRepo);
  final AppInfoRepo _appInfoRepo;
  final UserLocalDataSource _localUser;

  @override
  Future<Either<AppException, List<PaymentModel>>> getPayments() async {
    return guardEither(() async {
      final localUser = _localUser.getUser();
      if (localUser != null && localUser.isActiveLocal) {
        return Right(localUser.payments);
      }
      final appInfoResult = await _appInfoRepo.getAppInfo();
      return appInfoResult.fold((e) => Left(e), (appInfo) {
        return Right(appInfo.user.payments);
      });
    });
  }
}
