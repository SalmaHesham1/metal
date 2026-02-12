part of 'gold_cubit.dart';

@immutable
sealed class GoldState {}

final class GoldInitial extends GoldState {}

//get gold info
class GetGoldInfoLoadingState extends GoldState {}

class GetGoldInfoSuccessState extends GoldState {
  final GoldModel goldModel;

  GetGoldInfoSuccessState({required this.goldModel});
}

class GetGoldInfoErrorState extends GoldState {
  final String error;

  GetGoldInfoErrorState({required this.error});
}
