import 'package:dio/dio.dart';
import 'package:metal/core/network/api_constants.dart';
import 'package:metal/features/gold/data/model/gold_model.dart';
import 'package:metal/features/silver/data/model/silver_model.dart';
import 'package:retrofit/retrofit.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: ApiConstants.BASE_URL)
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  //get gold
  @GET(ApiConstants.goldURL)
  Future<GoldModel> getGoldInfo();

  //get silver
  @GET(ApiConstants.silverURL)
  Future<SilverModel> getSilverInfo();
}
