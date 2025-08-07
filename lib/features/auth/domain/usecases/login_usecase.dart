import 'package:flutter/foundation.dart' show immutable;
import 'package:getx_clean_architecture/common/controller/base_controller.dart';
import 'package:getx_clean_architecture/common/usecase/usecase.dart';
import 'package:getx_clean_architecture/features/auth/domain/repositories/auth_repository.dart';

@immutable
class LoginUseCase implements UseCase<AppResultState, LoginParams> {
  final AuthRepository authRepository;

  const LoginUseCase(this.authRepository);

  @override
  Future<AppResultState> call(LoginParams params) async {
    return await authRepository.login(
      email: params.email,
      password: params.password,
    );
  }
}

@immutable
class LoginParams {
  final String email;
  final String password;

  const LoginParams({
    required this.email,
    required this.password,
  });
}
