import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:metal/core/network/network_info.dart';

final sl = GetIt.instance;

Future<void> setup() async {
  //DioFactory instance
  // sl.registerLazySingleton<DioFactory>(() => DioFactory());

  // final Dio dio = await sl<DioFactory>().getDio();

  //NetworkInfo instance
  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(InternetConnectionChecker.instance),
  );
}
