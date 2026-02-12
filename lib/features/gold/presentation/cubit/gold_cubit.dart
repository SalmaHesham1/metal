import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:metal/core/network/error/api_result.dart';
import 'package:metal/features/gold/data/model/gold_model.dart';
import 'package:metal/features/gold/data/repo/gold_repo.dart';

part 'gold_state.dart';

class GoldCubit extends Cubit<GoldState> {
  final GoldRepo goldRepo;
  GoldCubit({required this.goldRepo}) : super(GoldInitial());

  //get gold info
  Future getGoldInfo({required BuildContext context}) async {
    emit(GetGoldInfoLoadingState());
    final ApiResult<GoldModel> response = await goldRepo.getGoldInfo(
      context: context,
    );
    response.map(
      success: (goldModel) {
        emit(GetGoldInfoSuccessState(goldModel: goldModel.data));
      },
      failure: (error) {
        emit(
          GetGoldInfoErrorState(
            error: error.errorHandler.apiErrorModel.message ?? error.toString(),
          ),
        );
      },
    );
  }
}
