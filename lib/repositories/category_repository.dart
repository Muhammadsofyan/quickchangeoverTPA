import 'package:quick_change_over/models/base_response.dart';

import '../helpers/base_repository.dart';
import '../models/setting.dart';
import '../utils/api.dart';

class CategoryRepository extends BaseRepository {
  Future<BaseResponse> getCategoryListR(
      {required String search, required int page}) async {
    final response = await fetch(kApiCategory,
        queryParameters: {'search': search, 'page': page, 'per_page': 50});

    if (response.statusCode == 200) {
      final List<Setting> data =
          List.from(response.data).map((e) => Setting.fromJson(e)).toList();

      return BaseResponse(
        statusCode: response.statusCode,
        data: data,
      );
    }

    return response;
  }

  Future<BaseResponse> getCategorySubtasksR({required int categoryId}) async {
    final response = await fetch(kApiSubtasks);

    if (response.statusCode == 200) {
      final List<Setting> data =
          List.from(response.data).map((e) => Setting.fromJson(e)).toList();

      return BaseResponse(
        statusCode: response.statusCode,
        data: data,
      );
    }

    return response;
  }
}
