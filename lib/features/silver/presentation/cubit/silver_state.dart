part of 'silver_cubit.dart';

@immutable
sealed class SilverState {}

final class SilverInitial extends SilverState {}

//get silver info
class GetSilverLoadingState extends SilverState {}

class GetSilverSuccessState extends SilverState {
  final SilverModel silverModel;

  GetSilverSuccessState({required this.silverModel});
}

class GetSilverErrorState extends SilverState {
  final String error;

  GetSilverErrorState({required this.error});
}
