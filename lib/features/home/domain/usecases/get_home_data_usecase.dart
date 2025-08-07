import 'package:flutter/foundation.dart' show immutable;
import 'package:getx_clean_architecture/common/controller/base_controller.dart';
import 'package:getx_clean_architecture/common/usecase/usecase.dart';
import 'package:getx_clean_architecture/features/home/domain/repositories/home_repository.dart';

@immutable
class GetHomeDataUseCase implements UseCase<AppResultState, NoParams> {
  final HomeRepository homeRepository;

  const GetHomeDataUseCase(this.homeRepository);

  @override
  Future<AppResultState> call(NoParams params) async {
    return await homeRepository.getHomeData();
  }
}

@immutable
class NoParams {
  const NoParams();
}
