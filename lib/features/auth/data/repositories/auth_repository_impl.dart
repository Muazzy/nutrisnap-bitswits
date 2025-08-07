import 'package:getx_clean_architecture/common/controller/base_controller.dart';
import 'package:getx_clean_architecture/core/api/api_exception.dart';
import 'package:getx_clean_architecture/core/api/api_helper.dart';
import 'package:getx_clean_architecture/core/api/api_url.dart';
import 'package:getx_clean_architecture/features/auth/data/models/user_model.dart';
import 'package:getx_clean_architecture/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl extends AuthRepository {
  final ApiHelper _helper;

  AuthRepositoryImpl({required ApiHelper helper}) : _helper = helper;

  @override
  Future<AppResultState> login(
      {required String email, required String password}) async {
    try {
      final res = await _helper.execute(
        method: Method.post,
        url: ApiUrl.login,
        data: {
          'email': email,
          'password': password,
        },
      );
      if (res.status) {
        final user = UserModel.fromJson(res.data);
        return AppResultState.success(user);
      }
      return AppResultState.error(res.message);
    } on ApiException catch (e) {
      return AppResultState.error(e.message);
    } catch (e) {
      return AppResultState.error(e.toString());
    }
  }
}
