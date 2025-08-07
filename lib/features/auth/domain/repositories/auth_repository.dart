import 'package:getx_clean_architecture/common/controller/base_controller.dart';

abstract class AuthRepository {
  Future<AppResultState> login({
    required String email,
    required String password,
  });
}
