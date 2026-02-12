import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:metal/core/network/error/api_result.dart';
import 'package:metal/features/silver/data/model/silver_model.dart';
import 'package:metal/features/silver/data/repo/silver_repo.dart';

part 'silver_state.dart';

class SilverCubit extends Cubit<SilverState> {
  final SilverRepo silverRepo;
  SilverCubit({required this.silverRepo}) : super(SilverInitial());

  getSilverInfo({required BuildContext context}) async {
    final ApiResult<SilverModel> response = await silverRepo.getSilverInfo(
      context: context,
    );
    response.map(
      success: (silverModel) {
        emit(GetSilverSuccessState(silverModel: silverModel.data));
      },
      failure: (error) {
        emit(
          GetSilverErrorState(
            error: error.errorHandler.apiErrorModel.message ?? error.toString(),
          ),
        );
      },
    );
  }
}
