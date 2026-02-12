import 'package:flutter/cupertino.dart';
import 'package:metal/core/network/api_service.dart';
import 'package:metal/core/network/error/api_result.dart';
import 'package:metal/core/network/error/error_handler.dart';
import 'package:metal/features/silver/data/model/silver_model.dart';

class SilverRepo {
  final ApiService apiService;

  SilverRepo({required this.apiService});

  Future<ApiResult<SilverModel>> getSilverInfo({
    required BuildContext context,
  }) async {
    try {
      final response = await apiService.getSilverInfo();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error, context));
    }
  }
}
