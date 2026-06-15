import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/domain/repositories/questions_repository.dart';
import 'package:mobile_app/ui/pages/my_progress_detail/cubit/my_progress_detail_cubit.dart';
import 'package:mobile_app/ui/widgets/generic_layout.dart';

import '../widgets/my_progress_detail_content.dart';

class MyProgressDetailView extends StatelessWidget {
  const MyProgressDetailView({super.key, required this.examenId});

  final String examenId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          MyProgressDetailCubit(context.read<QuestionsRepository>())
            ..getAttemptDetail(attemptId: examenId),
      child: const GenericLayout(body: MyProgressDetailContent()),
    );
  }
}
