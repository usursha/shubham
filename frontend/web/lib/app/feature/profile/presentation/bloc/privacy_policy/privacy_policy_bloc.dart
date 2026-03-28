import 'package:bloc/bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ops360/app/feature/profile/domain/entities/privacy_policy.dart';
import 'package:ops360/app/feature/profile/domain/usecases/get_privacy_policy_uc.dart';

part 'privacy_policy_event.dart';
part 'privacy_policy_state.dart';
part 'privacy_policy_bloc.freezed.dart';

class PrivacyPolicyBloc extends Bloc<PrivacyPolicyEvent, PrivacyPolicyState> {
  PrivacyPolicyBloc(this._getPrivacyPolicyUc) : super(const PrivacyPolicyState()) {
    on<_Fetch>(_onFetch);
  }
  final GetPrivacyPolicyUc _getPrivacyPolicyUc;

  Future<void> _onFetch(_Fetch event, Emitter<PrivacyPolicyState> emit) async {
    emit(state.copyWith(status: BlocStatus.loading));

    try {
      final result = await _getPrivacyPolicyUc();

      result.fold((l) {
        emit(state.copyWith(status: BlocStatus.error, privacyPolicy: null));
      }, (r) {
        if (r.content.isEmpty) {
          emit(state.copyWith(status: BlocStatus.error, privacyPolicy: null));
        } else {
          emit(state.copyWith(status: BlocStatus.success, privacyPolicy: r));
        }
      });
    } catch (e) {
      emit(state.copyWith(status: BlocStatus.error, privacyPolicy: null));
    }
  }
}
