import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:it_fin_cloaca/core/customs/app_error_row.dart';
import 'package:it_fin_cloaca/core/utils/app_constants.dart';
import 'package:it_fin_cloaca/features/presentation/logic/documents/documents_cubit.dart';
import 'package:it_fin_cloaca/features/presentation/widgets/to_right_button.dart';
import 'package:styled_widget/styled_widget.dart';

import '../../../../core/customs/app_policy_and_version.dart';
import '../../../../core/theme/app_textstyles.dart';
import '../../widgets/top_bar.dart';

class DocumentsScreen extends StatelessWidget {
  const DocumentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final docsCubit = context.read<DocumentsCubit>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: RefreshIndicator.adaptive(
          onRefresh: () => docsCubit.getDocs(),
          child: CustomScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: const EdgeInsets.all(25),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TopBar(canBack: true),
                      Gap(30),
                      Text('Документы', style: AppTextStyles.f24w600),
                      Gap(30),
                      Expanded(
                        child: BlocBuilder<DocumentsCubit, DocumentsState>(
                          builder: (context, state) {
                            return state.maybeWhen(
                              loaded: (docs) => Column(
                                children: docs.isEmpty
                                    ? [
                                        Align(
                                          alignment: Alignment.center,
                                          child: Text(
                                            'Список документов пуст',
                                            textAlign: TextAlign.center,
                                            style: AppTextStyles.f14w500,
                                          ),
                                        ),
                                      ]
                                    : docs
                                          .map(
                                            (doc) => ToRightButton(
                                              label: doc.title,
                                              height: null,
                                              innerPadding: EdgeInsets.all(25),
                                              onPress: () =>
                                                  AppConstants.urlNavigate(
                                                    context,
                                                    doc.url,
                                                  ),
                                            ).padding(bottom: 10),
                                          )
                                          .toList(),
                              ),
                              loading: () => Align(
                                alignment: Alignment.center,
                                child: CircularProgressIndicator(),
                              ),
                              error: (e) => Align(
                                alignment: Alignment.center,
                                child: AppErrorRow(error: e),
                              ),
                              orElse: () => SizedBox(),
                            );
                          },
                        ),
                      ),
                      Gap(40),
                      AppPolicyAndVersion(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
