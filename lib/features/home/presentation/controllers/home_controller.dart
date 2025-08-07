import 'package:get/get.dart';
import 'package:getx_clean_architecture/common/controller/base_controller.dart';
import 'package:getx_clean_architecture/common/utils/app_snackbar.dart';
import 'package:getx_clean_architecture/features/home/data/models/home_response_model.dart';
import 'package:getx_clean_architecture/features/home/domain/usecases/get_home_data_usecase.dart';

class HomeController extends GetxController {
  final GetHomeDataUseCase getHomeDataUseCase;

  HomeController({required this.getHomeDataUseCase});

  final RxBool isLoading = false.obs;
  final Rx<HomeResponseModel?> homeData = Rx<HomeResponseModel?>(null);

  Future<void> fetchHomeData() async {
    isLoading.value = true;

    final result = await getHomeDataUseCase(const NoParams());

    if (result is SuccessState) {
      homeData.value = result.value as HomeResponseModel;
    } else if (result is ErrorState) {
      AppSnackBar.showErrorMessage(
          result.failure?.message ?? 'Failed to load home data');
    }

    isLoading.value = false;
  }

  @override
  void onInit() {
    super.onInit();
    fetchHomeData();
  }
}
