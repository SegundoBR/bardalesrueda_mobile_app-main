import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/domain/models/user/user_entity_model.dart';
import 'package:mobile_app/ui/cubit/generic_cubit.dart';
import 'package:mobile_app/ui/pages/diagnostic_evaluation/widgets/diagnostic_evaluation_content.dart';
import 'package:mobile_app/ui/widgets/generic_layout.dart';

import '../cubit/diagnostic_evaluation_cubit.dart';

class DiagnosticEvaluationView extends StatefulWidget {
  const DiagnosticEvaluationView({super.key, this.examId});

  final String? examId;

  @override
  State<DiagnosticEvaluationView> createState() =>
      _DiagnosticEvaluationViewState();
}

class _DiagnosticEvaluationViewState extends State<DiagnosticEvaluationView> {
  UserEntityModel? user;

  @override
  void initState() {
    super.initState();

    user = context.read<GenericCubit>().state.user;
  }

  @override
  Widget build(BuildContext context) {
    return GenericLayout(
      safeAreaBottom: false,
      body: BlocProvider(
        create: (BuildContext context) =>
            DiagnosticEvaluationCubit(RepositoryProvider.of(context))
              ..getQuestions(examId: widget.examId),
        child: DiagnosticEvaluationContent(user: user, examId: widget.examId),
      ),
    );
  }
}
