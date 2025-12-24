import 'package:dartz/dartz.dart';

import '../../../core/error/app_exception.dart';
import '../../data/models/payment/payment_model.dart';

abstract class PaymentsRepo {
  Future<Either<AppException, List<PaymentModel>>> getPayments();
}
