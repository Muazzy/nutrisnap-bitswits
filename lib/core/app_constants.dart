// ignore_for_file: constant_identifier_names, non_constant_identifier_names

import 'package:getx_clean_architecture/features/auth/data/models/user_model.dart';

class AppConstants {
  AppConstants._();

  static const APP_NAME = "Flutter App";
  static String TOKEN =
      "6369de3d8da8e764cc3c1cbe4121bb6741875de2c30dfd39df8fd351b6a508ea";
  static String FCM_TOKEN = "";
  static UserModel? APP_USER;
}
