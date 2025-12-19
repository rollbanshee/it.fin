// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:it_fin_cloaca/features/data/models/doc/doc_model.dart';

import '../../../domain/repository/documents_repo.dart';

part 'documents_state.dart';
part 'documents_cubit.freezed.dart';

class DocumentsCubit extends Cubit<DocumentsState> {
  final DocumentsRepo _documentsRepo;
  DocumentsCubit(this._documentsRepo) : super(DocumentsState.initial()) {
    getDocs();
  }

  Future<void> getDocs() async {
    emit(DocumentsState.loading());
    await Future.delayed(Duration(seconds: 2));
    final result = await _documentsRepo.getDocs();
    result.fold(
      (l) => emit(DocumentsState.error(l.message)),
      (r) => emit(DocumentsState.loaded(r)),
    );
  }
}
