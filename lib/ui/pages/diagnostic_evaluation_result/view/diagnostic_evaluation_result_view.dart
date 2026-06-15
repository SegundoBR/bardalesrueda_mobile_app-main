import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/ui/widgets/generic_layout.dart';

import '../cubit/diagnostic_evaluation_result_cubit.dart';
import '../widgets/diagnostic_evaluation_result_content.dart';

class DiagnosticEvaluationResultView extends StatelessWidget {
  const DiagnosticEvaluationResultView({
    super.key,
    required this.score,
    required this.totalQuestions,
  });

  final int score;
  final int totalQuestions;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          DiagnosticEvaluationResultCubit()
            ..setResult(score: score, totalQuestions: totalQuestions),
      child: const GenericLayout(body: DiagnosticEvaluationResultContent()),
    );
  }
}
