import 'package:dartz/dartz.dart';

import '../../../core/error/exception.dart';

abstract class LoanTermsRepo {
  Future<bool> isLoanTermsAccepted();
  Future<Either<AppException, bool>> setLoanTermsAccepted();
}
