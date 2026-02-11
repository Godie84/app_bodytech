import 'package:get/get.dart';
import '../modules/auth/views/login_view.dart';
import '../modules/auth/views/register_view.dart';
import '../modules/auth/controllers/auth_controller.dart';
import '../modules/home/views/home_view.dart';
import '../modules/home/controllers/home_controller.dart';
import '../modules/detail/views/detail_view.dart';
import '../modules/detail/controllers/detail_controller.dart';
import 'app_routes.dart';

class AppPages {
  static const initial = Routes.login;  // ← lowerCamelCase

  static final routes = [
    GetPage(
      name: Routes.login,  // ← Cambiado a lowerCamelCase
      page: () => LoginView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<AuthController>(() => AuthController());
      }),
    ),
    GetPage(
      name: Routes.register,  // ← Cambiado a lowerCamelCase
      page: () => RegisterView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<AuthController>(() => AuthController());
      }),
    ),
    GetPage(
      name: Routes.home,  // ← Cambiado a lowerCamelCase
      page: () => HomeView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<HomeController>(() => HomeController());
      }),
    ),
    GetPage(
      name: Routes.detail,  // ← Cambiado a lowerCamelCase
      page: () => DetailView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<DetailController>(() => DetailController());
      }),
    ),
  ];
}