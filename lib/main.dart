import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'api/api_service.dart';
import 'app_data.dart';

import 'controller/home_screen_controller.dart';
import 'controller/post_details_controller.dart';
import 'controller/user_profile_controller.dart';

import 'screens/home_screen.dart';
import 'screens/post_details_screen.dart';
import 'screens/user_profile_screen.dart' hide UserProfileController;


/// GLOBAL DEPENDENCIES
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ApiService>(ApiService(), permanent: true);
    Get.put<AppData>(AppData.instance, permanent: true);
  }
}


/// HOME SCREEN BINDING
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeScreenController>(
          () => HomeScreenController(),
    );
  }
}


/// POST DETAILS BINDING
class PostDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PostDetailsController>(
          () => PostDetailsController(),
    );
  }
}


/// USER PROFILE BINDING
class UserProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserProfileController>(
          () => UserProfileController(),
    );
  }
}



/// MAIN APP
void main() {
  runApp(const MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Social Media App',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),

      initialBinding: InitialBinding(),

      initialRoute: '/',

      getPages: [

        /// HOME
        GetPage(
          name: '/',
          page: () => const HomeScreen(),
          binding: HomeBinding(),
        ),

        /// POST DETAILS
        GetPage(
          name: '/post/:postId',
          page: () => const PostDetailsScreen(),
          binding: PostDetailsBinding(),
        ),

        /// USER PROFILE
        GetPage(
          name: '/user/:userId',
          page: () => const UserProfileScreen(),
          binding: UserProfileBinding(),
        ),
      ],
    );
  }
}