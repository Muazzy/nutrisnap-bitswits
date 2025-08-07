import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:getx_clean_architecture/core/theme/app_theme.dart';
import 'package:getx_clean_architecture/di.dart';
import 'package:getx_clean_architecture/routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependency();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      useInheritedMediaQuery: true,
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          theme: AppTheme.lightTheme(),
          title: 'Flutter Demo',
          debugShowCheckedModeBanner: false,
          initialRoute: Routes.splashScreen,
          getPages: Routes.getPages(),
        );
      },
    );
  }
}
