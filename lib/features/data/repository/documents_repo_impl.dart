import 'package:dartz/dartz.dart';
import 'package:it_fin_cloaca/core/repo/base_repo.dart';
import 'package:it_fin_cloaca/features/data/models/doc/doc_model.dart';
import 'package:it_fin_cloaca/features/domain/repository/app_info_repo.dart';

import '../../../core/error/app_exception.dart';
import '../../domain/repository/documents_repo.dart';

class DocumentsRepoImpl with BaseRepo implements DocumentsRepo {
  DocumentsRepoImpl(this._appInfoRepo);
  final AppInfoRepo _appInfoRepo;

  @override
  Future<Either<AppException, List<DocModel>>> getDocs() async {
    return guardEither(() async {
      final appInfoResult = await _appInfoRepo.getAppInfo();
      return appInfoResult.fold(Left.new, (appInfo) {
        return Right(appInfo.docs);
      });
    });
  }
}
