import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/domain/repositories/questions_repository.dart';
import 'package:mobile_app/ui/widgets/generic_layout.dart';

import '../cubit/reinforcement_cubit.dart';
import '../widgets/reinforcement_content.dart';

class ReinforcementView extends StatelessWidget {
  const ReinforcementView({super.key});

  @override
  Widget build(BuildContext context) {
    return GenericLayout(
      body: BlocProvider(
        create: (context) =>
            ReinforcementCubit(context.read<QuestionsRepository>())..getExams(),
        child: ReinforcementContent(),
      ),
    );
  }
}
