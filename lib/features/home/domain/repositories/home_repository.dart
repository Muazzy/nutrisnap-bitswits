import 'package:getx_clean_architecture/common/controller/base_controller.dart';

abstract class HomeRepository {
  Future<AppResultState> getHomeData();
}
