import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:metal/core/network/api_service.dart';
import 'package:metal/core/network/dio_factory.dart';
import 'package:metal/core/network/network_info.dart';
import 'package:metal/features/gold/data/repo/gold_repo.dart';
import 'package:metal/features/gold/presentation/cubit/gold_cubit.dart';
import 'package:metal/features/silver/data/repo/silver_repo.dart';
import 'package:metal/features/silver/presentation/cubit/silver_cubit.dart';

final sl = GetIt.instance;

Future<void> setup() async {
  //DioFactory instance
  sl.registerLazySingleton<DioFactory>(() => DioFactory());

  final Dio dio = await sl<DioFactory>().getDio();

  //NetworkInfo instance
  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(InternetConnectionChecker.instance),
  );

  //api services
  sl.registerLazySingleton<ApiService>(() => ApiService(dio));
  //gold repo
  sl.registerLazySingleton<GoldRepo>(
    () => GoldRepo(apiService: sl<ApiService>()),
  );
  //gold cubit
  sl.registerLazySingleton<GoldCubit>(
    () => GoldCubit(goldRepo: sl<GoldRepo>()),
  );

  //silver repo
  sl.registerLazySingleton<SilverRepo>(
    () => SilverRepo(apiService: sl<ApiService>()),
  );
  //silver cubit
  sl.registerLazySingleton<SilverCubit>(
    () => SilverCubit(silverRepo: sl<SilverRepo>()),
  );
}
