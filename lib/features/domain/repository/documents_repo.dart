import 'package:dartz/dartz.dart';

import '../../../core/error/exception.dart';
import '../../data/models/doc/doc_model.dart';

abstract class DocumentsRepo {
  Future<Either<AppException, List<DocModel>>> getDocs();
}
