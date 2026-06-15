import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/domain/repositories/questions_repository.dart';
import 'package:mobile_app/ui/pages/my_progress/cubit/my_progress_cubit.dart';
import 'package:mobile_app/ui/pages/my_progress/widgets/my_progress_content.dart';
import 'package:mobile_app/ui/widgets/generic_layout.dart';

class MyProgressView extends StatelessWidget {
  const MyProgressView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          MyProgressCubit(context.read<QuestionsRepository>())..getHistory(),
      child: const GenericLayout(body: MyProgressContent()),
    );
  }
}
