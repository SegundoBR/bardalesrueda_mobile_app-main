import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/ui/pages/splash/view/splash_view.dart';

import '../../../../../domain/exceptions/exceptions.dart';
import '../../../../widgets/generic_layout.dart';
import '../cubit/login_cubit.dart';
import '../widgets/login_content.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return GenericLayout(
      body: BlocProvider(
        create: (context) => LoginCubit(RepositoryProvider.of(context)),
        child: BlocListener<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state.statusPage == StatusPage.success) {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const SplashView()),
                (_) => false,
              );
              return;
            }

            if (state.message.isNotEmpty &&
                state.statusPage != StatusPage.loading &&
                state.statusPage != StatusPage.initial) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          child: LoginContent(),
        ),
      ),
    );
  }
}
