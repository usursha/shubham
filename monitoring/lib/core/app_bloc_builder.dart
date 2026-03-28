import 'package:another_flushbar/flushbar_helper.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:monitoring/api/response_handler.dart';
import 'package:monitoring/common_libs.dart';
import 'package:monitoring/core/common_state.dart';
import 'package:monitoring/utils/constants/constants.dart';
import 'package:monitoring/widgets/small_circular_loaders.dart';

class AppBlocBuilder<B extends StateStreamable<S>, S extends CommonState>
    extends StatelessWidget {
  final B? bloc;
  final Widget Function(BuildContext, S) onSuccess;
  const AppBlocBuilder({super.key, this.bloc, required this.onSuccess});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<B, S>(
      bloc: bloc,
      builder: (context, state) {
        if (state.status == BlocStatus.error &&
            state.errorMsg == ResponseHandler.unauthorised) {
          FlushbarHelper.createError(
              message: '',
              title: 'Unauthorised! Please Login Again!',
              duration: const Duration(seconds: 1));
          User.logout();
          context.go(ScreenPaths.login);
        }

        if (state.status case BlocStatus.initial || BlocStatus.loading) {
          return const Center(
            child: SmallCircularLoader(),
          );
        }

        if (state.status == BlocStatus.success) {
          return onSuccess.call(context, state);
        }

        if (state.status == BlocStatus.error) {
          return const Center(
            child: Text("Error Data not found"),
          );
        }

        return const Center(
          child: Text("Error Data not found"),
        );
      },
    );
  }
}
