import 'package:get/get.dart';
import '../api/api_service.dart';
import '../app_data.dart';
import '../models/comment_model.dart';
import '../models/post_model.dart';
import '../models/user_model.dart';

class PostDetailsController extends GetxController {
  final ApiService _apiService = Get.find<ApiService>();
  final AppData _appData = Get.find<AppData>();

  late int postId;

  var isLoading = true.obs;
  PostModel? post;
  UserModel? user;
  var comments = <CommentModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    postId = int.parse(Get.parameters['postId']!);
    fetchDetails();
  }

  Future<void> fetchDetails() async {
    try {
      isLoading.value = true;

      post = _appData.getPostById(postId);

      if (post != null) {
        user = _appData.getUserById(post!.userId);
      }

      if (_appData.getCommentsForPost(postId).isEmpty) {
        final fetchedComments = await _apiService.getComments(postId);
        _appData.setCommentsForPost(postId, fetchedComments);
      }

      comments.assignAll(_appData.getCommentsForPost(postId));
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}