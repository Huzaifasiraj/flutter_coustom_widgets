import 'package:fluttercustomwidgets/app/routes/routes.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

import '../../bindings/AuthBinding.dart';
import '../views/home_screen.dart';


class AppPages {
  static final pages = [

    GetPage(
      name: Routes.Home_Screen,
      page: () => HomeScreen(),
      binding: AuthBinding(),
    ),
  ];
}
