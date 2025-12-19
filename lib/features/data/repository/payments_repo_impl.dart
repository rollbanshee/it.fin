import 'package:dartz/dartz.dart';
import 'package:it_fin_cloaca/features/domain/repository/app_info_repo.dart';

import '../../../core/error/exception.dart';
import '../../domain/repository/payments_repo.dart';
import '../models/payment/payment_model.dart';

class PaymentsRepoImpl implements PaymentsRepo {
  PaymentsRepoImpl(this._appInfoRepo);
  final AppInfoRepo _appInfoRepo;

  @override
  Future<Either<AppException, List<PaymentModel>>> getPayments() async {
    final appInfoResult = await _appInfoRepo.getAppInfo();
    return appInfoResult.fold((e) => Left(e), (appInfo) {
      return Right(appInfo.payments);
    });
  }
}
