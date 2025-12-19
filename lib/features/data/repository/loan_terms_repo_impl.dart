import 'package:dartz/dartz.dart';

import '../../../core/error/exception.dart';
import '../../domain/repository/home_repo.dart';
import '../../domain/repository/loan_terms_repo.dart';
import '../datasources/local/user_local_data_source.dart';

class LoanTermsRepoImpl implements LoanTermsRepo {
  LoanTermsRepoImpl(this._local, this._homeRepo);
  final UserLocalDataSource _local;
  final HomeRepo _homeRepo;

  @override
  Future<bool> isLoanTermsAccepted() async {
    final user = _homeRepo.cachedUser ?? _local.getUser();
    return user?.order?.loanTermsAccepted ?? false;
  }

  @override
  Future<Either<AppException, bool>> setLoanTermsAccepted() async {
    try {
      final user = _homeRepo.cachedUser ?? _local.getUser();

      if (user == null) {
        return Left(
          AppException(
            'Пользователь не найден',
            type: AppErrorType.unauthorized,
          ),
        );
      }

      final updatedUser = user.copyWith(
        order: user.order?.copyWith(loanTermsAccepted: true),
      );

      await _local.saveUser(updatedUser);
      _homeRepo.setCachedUser(updatedUser);

      return const Right(true);
    } catch (e) {
      return Left(AppException('Ошибка сохранения условий займа: $e'));
    }
  }
}
