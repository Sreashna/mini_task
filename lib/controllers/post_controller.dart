import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import '../model/post.dart';
import '../service/api_service.dart';


class PostController extends GetxController {
  final ApiService _api = ApiService();
  final Box<Post> _box = Hive.box<Post>('postsBox');

  var posts = <Post>[].obs;
  var isLoading = false.obs;
  var error = ''.obs;
  var isOfflineShowing = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadPosts();
  }

  Future<void> loadPosts({bool forceRefresh = false}) async {
    error.value = '';
    isLoading.value = true;

    final conn = await Connectivity().checkConnectivity();
    final isOnline = conn != ConnectivityResult.none;

    try {
      if (isOnline) {
        final fetched = await _api.fetchPosts();
        posts.assignAll(fetched);
        await _saveToCache(fetched);
        isOfflineShowing.value = false;
      } else {
        final cached = _loadFromCache();
        if (cached.isNotEmpty) {
          posts.assignAll(cached);
          isOfflineShowing.value = true;
        } else {
          error.value = 'No internet connection and no cached data available.';
        }
      }
    } catch (e) {
      final cached = _loadFromCache();
      if (cached.isNotEmpty) {
        posts.assignAll(cached);
        isOfflineShowing.value = true;
      } else {
        error.value = 'Failed to load posts. ${e.toString()}';
      }
    } finally {
      isLoading.value = false;
    }
  }

  List<Post> _loadFromCache() {
    final list = <Post>[];
    for (var key in _box.keys) {
      final p = _box.get(key);
      if (p != null) list.add(p);
    }
    list.sort((a, b) => a.id.compareTo(b.id));
    return list;
  }

  Future<void> _saveToCache(List<Post> list) async {
    await _box.clear();
    for (var p in list) {
      await _box.put(p.id, p);
    }
  }
}
