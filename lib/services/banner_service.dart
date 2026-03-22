import 'package:flutter/foundation.dart' show debugPrint;
import 'package:get/get.dart';

import '../core/constants/app_constants.dart';
import '../data/models/api_response.dart';
import '../data/models/banner_model.dart';
import 'api_service_interface.dart';

class BannerService extends GetxService {
  final ApiServiceInterface _apiService;

  BannerService({required ApiServiceInterface apiService}) : _apiService = apiService;

  Future<ApiResponse<List<Banner>>> getBanners() async {
    return await _apiService.get<List<Banner>>(
      AppConstants.banners,
      requiresAuth: false,
      fromJson: (data) {
        // Check if the response is a Map with a data field
        if (data is Map<String, dynamic> && data.containsKey('data')) {
          // Extract the data field which should be a List
          final dataList = data['data'];
          if (dataList is List) {
            // Map each item in the list to a Banner object
            return List<Banner>.from(
              dataList.map((x) => Banner.fromJson(x)),
            );
          } else {
            // If data is not a list, return an empty list
            debugPrint('Banner data is not a list: $dataList');
            return <Banner>[];
          }
        } else if (data is List) {
          // If the response is already a list, map it directly
          return List<Banner>.from(
            data.map((x) => Banner.fromJson(x)),
          );
        } else {
          // Fallback for unexpected format
          debugPrint('Unexpected banner response format: $data');
          return <Banner>[];
        }
      },
    );
  }

  Future<ApiResponse<Banner>> getBanner(String id) async {
    return await _apiService.get<Banner>(
      '${AppConstants.banners}/$id',
      requiresAuth: false,
      fromJson: (data) {
        // Check if the response is a Map with a data field
        if (data is Map<String, dynamic> && data.containsKey('data')) {
          // Extract the data field which should be a Map
          final bannerData = data['data'];
          if (bannerData is Map<String, dynamic>) {
            // Convert to Banner object
            return Banner.fromJson(bannerData);
          } else {
            debugPrint('Banner data is not a map: $bannerData');
            return Banner.fromJson({});
          }
        } else if (data is Map<String, dynamic>) {
          // If the response is already a map, convert directly
          return Banner.fromJson(data);
        } else {
          // Fallback for unexpected format
          debugPrint('Unexpected banner response format: $data');
          return Banner.fromJson({});
        }
      },
    );
  }

  Future<ApiResponse<bool>> trackBannerView(String id) async {
    final endpoint = AppConstants.bannerView.replaceAll(':id', id);
    return await _apiService.post<bool>(
      endpoint,
      requiresAuth: false,
      fromJson: (data) {
        // We just need to return true regardless of the response format
        // as long as the request was successful
        debugPrint('Track banner view response: $data');
        return true;
      },
    );
  }

  Future<ApiResponse<bool>> trackBannerClick(String id) async {
    final endpoint = AppConstants.bannerClick.replaceAll(':id', id);
    return await _apiService.post<bool>(
      endpoint,
      requiresAuth: false,
      fromJson: (data) {
        // We just need to return true regardless of the response format
        // as long as the request was successful
        debugPrint('Track banner click response: $data');
        return true;
      },
    );
  }
}
