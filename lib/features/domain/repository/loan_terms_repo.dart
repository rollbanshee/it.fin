import 'package:dartz/dartz.dart';

import '../../../core/error/app_exception.dart';

abstract class LoanTermsRepo {
  Future<Either<AppException, bool>> getLoanTermsAccepted();
  Future<Either<AppException, bool>> setLoanTermsAccepted();
}
