import 'package:getx_clean_architecture/common/utils/logger.dart';
import 'package:getx_clean_architecture/core/app_constants.dart';
import 'package:getx_clean_architecture/features/auth/data/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageHelper {
  final SharedPreferences _prefs;

  LocalStorageHelper(this._prefs);

  Future<void> saveUser(UserModel user) async {
    try {
      _prefs.setString("user", user.encode());
      AppConstants.APP_USER = user;
    } catch (error) {
      logger.e(error);
    }
  }

  Future<UserModel?> retrieveUser() async {
    try {
      final userString = _prefs.getString("user");
      if (userString != null) {
        return UserModel.decode(userString);
      } else {
        return null;
      }
    } catch (error) {
      logger.e(error);
      return null;
    }
  }

  Future<void> saveApiToken(String token) async {
    try {
      _prefs.setString("api_token", token);
      AppConstants.TOKEN = token;
    } catch (error) {
      logger.e(error);
    }
  }

  Future<String?> retrieveApiToken() async {
    try {
      final apiToken = _prefs.getString("api_token");
      if (apiToken != null) {
        AppConstants.TOKEN = apiToken;
        return apiToken;
      } else {
        return null;
      }
    } catch (error) {
      logger.e(error);
      return null;
    }
  }

  Future<void> removeApiToken() async {
    try {
      _prefs.remove("api_token");
      AppConstants.TOKEN = "";
    } catch (error) {
      logger.e(error);
    }
  }

  Future<void> removeUser() async {
    try {
      _prefs.remove("user");
      AppConstants.APP_USER = null;
    } catch (error) {
      logger.e(error);
    }
  }

  Future<void> saveFCM(String accessToken) async {
    _prefs.setString('fcm', accessToken);
  }

  Future<String?> retrieveFCM() async {
    final fcm = _prefs.getString("fcm");
    if (fcm != null) {
      return fcm;
    } else {
      return null;
    }
  }

  Future<void> setIsFirstLaunchToYes() async {
    _prefs.setInt('is_first', 1);
  }

  Future<int?> getIsFirstLaunch() async {
    final value = _prefs.getInt("is_first");
    return value;
  }
}
