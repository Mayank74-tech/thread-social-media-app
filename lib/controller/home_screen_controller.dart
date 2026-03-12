import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../api/api_service.dart';
import '../models/post_model.dart';
import '../app_data.dart';

class HomeScreenController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();
  final AppData _appData = Get.find<AppData>();

  var isLoading = true.obs;
  var posts = <PostModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchInitialData();
  }

  Future<void> fetchInitialData() async {
    try {
      isLoading.value = true;

      final fetchedPosts = await _apiService.getPosts();
      final fetchedUsers = await _apiService.getUsers();

      _appData.setPosts(fetchedPosts);
      _appData.setUsers(fetchedUsers);

      posts.assignAll(fetchedPosts);
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load data: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> createPost(String title, String body) async {
    if (title.trim().isEmpty && body.trim().isEmpty) {
      Get.snackbar(
        "Error",
        "Post content cannot be empty",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    try {
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      final newPost = PostModel(
        userId: 1,
        id: 0,
        title: title,
        body: body,
      );

      final createdPost = await _apiService.createPost(newPost);

      _appData.addPost(createdPost);
      posts.insert(0, createdPost);

      Get.back(); // close loading

      Get.snackbar(
        "Success",
        "Post created successfully",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.back();

      Get.snackbar(
        "Error",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}