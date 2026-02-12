import 'package:flutter/material.dart';
import 'package:metal/core/network/api_service.dart';
import 'package:metal/core/network/error/api_result.dart';
import 'package:metal/core/network/error/error_handler.dart';
import 'package:metal/features/gold/data/model/gold_model.dart';

class GoldRepo {
  final ApiService apiService;

  GoldRepo({required this.apiService});

  //get gold
  Future<ApiResult<GoldModel>> getGoldInfo({
    required BuildContext context,
  }) async {
    try {
      final goldModel = await apiService.getGoldInfo();
      return ApiResult.success(goldModel);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error, context));
    }
  }
}
