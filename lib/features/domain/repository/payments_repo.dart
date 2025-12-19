import 'package:dartz/dartz.dart';

import '../../../core/error/exception.dart';
import '../../data/models/payment/payment_model.dart';

abstract class PaymentsRepo {
  Future<Either<AppException, List<PaymentModel>>> getPayments();
}
