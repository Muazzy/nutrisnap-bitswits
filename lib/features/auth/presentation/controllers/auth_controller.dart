import 'package:get/get.dart';
import 'package:getx_clean_architecture/common/controller/base_controller.dart';
import 'package:getx_clean_architecture/common/utils/app_snackbar.dart';
import 'package:getx_clean_architecture/core/app_constants.dart';
import 'package:getx_clean_architecture/core/storage/local_storage_helper.dart';
import 'package:getx_clean_architecture/di.dart';
import 'package:getx_clean_architecture/features/auth/data/models/user_model.dart';
import 'package:getx_clean_architecture/features/auth/domain/usecases/login_usecase.dart';
import 'package:getx_clean_architecture/routes.dart';

class AuthController extends GetxController {
  final LoginUseCase loginUseCase;

  AuthController({required this.loginUseCase});

  final RxBool isLoading = false.obs;

  Future<void> checkAuthStatus() async {
    try {
      final localStorageHelper = getIt<LocalStorageHelper>();

      // Check if user and token are saved in local storage
      final savedUser = await localStorageHelper.retrieveUser();
      final savedToken = await localStorageHelper.retrieveApiToken();

      if (savedUser != null && savedToken != null && savedToken.isNotEmpty) {
        // User is logged in, set app constants and navigate to home
        AppConstants.APP_USER = savedUser;
        AppConstants.TOKEN = savedToken;
        Get.offAllNamed(Routes.homeScreen);
      } else {
        // User is not logged in, navigate to login screen
        Get.offAllNamed(Routes.loginScreen);
      }
    } catch (e) {
      // If any error occurs, navigate to login screen
      Get.offAllNamed(Routes.loginScreen);
    }
  }

  Future<void> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    isLoading.value = true;

    final result = await loginUseCase(LoginParams(
      email: email,
      password: password,
    ));

    if (result is SuccessState) {
      final user = result.value as UserModel;

      AppConstants.APP_USER = user;
      AppConstants.TOKEN = user.accessToken ?? '';
      if (rememberMe) {
        await getIt<LocalStorageHelper>().saveUser(user);
        await getIt<LocalStorageHelper>().saveApiToken(user.accessToken ?? '');
      }
      Get.offAllNamed(Routes.homeScreen);
    } else if (result is ErrorState) {
      AppSnackBar.showErrorMessage(result.failure?.message ?? 'Login failed');
    }
    isLoading.value = false;
  }

  void logout() async {
    getIt<LocalStorageHelper>().removeUser();
    getIt<LocalStorageHelper>().removeApiToken();
    AppConstants.APP_USER = null;
    AppConstants.TOKEN = '';
    Get.offAllNamed(Routes.loginScreen);
  }
}
