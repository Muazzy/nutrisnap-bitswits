import 'package:getx_clean_architecture/common/controller/base_controller.dart';
import 'package:getx_clean_architecture/core/api/api_exception.dart';
import 'package:getx_clean_architecture/core/api/api_helper.dart';
import 'package:getx_clean_architecture/core/api/api_url.dart';
import 'package:getx_clean_architecture/features/home/data/models/home_response_model.dart';
import 'package:getx_clean_architecture/features/home/domain/repositories/home_repository.dart';

class HomeRepositoryImpl extends HomeRepository {
  final ApiHelper _helper;

  HomeRepositoryImpl({required ApiHelper helper}) : _helper = helper;

  @override
  Future<AppResultState> getHomeData() async {
    try {
      final res = await _helper.execute(
        method: Method.get,
        url: ApiUrl.home,
        headerWithAuth: true,
      );
      if (res.status) {
        final homeData = HomeResponseModel.fromJson(res.data);
        return AppResultState.success(homeData);
      }
      return AppResultState.error(res.message);
    } on ApiException catch (e) {
      return AppResultState.error(e.message);
    } catch (e) {
      return AppResultState.error(e.toString());
    }
  }
}
