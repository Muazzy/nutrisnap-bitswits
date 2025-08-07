import 'package:get/get.dart';
import 'package:getx_clean_architecture/splash_screen.dart';
import 'package:getx_clean_architecture/features/auth/presentation/views/login_screen.dart';
import 'package:getx_clean_architecture/features/home/presentation/views/home_screen.dart';

class Routes {
  //Auth
  static String splashScreen = '/';
  static String loginScreen = '/LoginScreen';
  //Home
  static String homeScreen = '/HomeScreen';

  static List<GetPage> getPages() => [
        GetPage(
          name: splashScreen,
          page: () => const SplashScreen(),
        ),
        GetPage(
          name: loginScreen,
          page: () => const LoginScreen(),
        ),
        GetPage(
          name: homeScreen,
          page: () => const HomeScreen(),
        ),
      ];
}
