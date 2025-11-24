import 'package:get/get.dart';
import '../views/login_view.dart';
import '../views/dashboard_view.dart';
import '../views/postlist_view.dart';

class AppRoutes {
  static const login = '/';
  static const dashboard = '/dashboard';
  static const posts = '/posts';

  static final routes = [
    GetPage(name: login, page: () => const LoginView()),
    GetPage(name: dashboard, page: () => const DashboardView()),
    GetPage(name: posts, page: () => const PostListView()),
  ];
}
