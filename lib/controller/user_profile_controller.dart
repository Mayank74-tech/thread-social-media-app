// Controller
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart' show GetxController;

import '../app_data.dart';
import '../models/user_model.dart';

class UserProfileController extends GetxController {
  final AppData _appData = AppData.instance;
  final int userId = int.parse(Get.parameters['userId']!);

  UserModel? user;

  @override
  void onInit() {
    super.onInit();
    // User data is fetched on app start, so we just get it from the singleton
    user = _appData.getUserById(userId);
  }
}